import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../planner/domain/meal_slot.dart';
import '../../recipes/domain/dish_role.dart';
import '../domain/generator_settings.dart';
import '../domain/generator_settings_repository.dart';

/// Local Drift-backed implementation of [GeneratorSettingsRepository].
class DriftGeneratorSettingsRepository implements GeneratorSettingsRepository {
  DriftGeneratorSettingsRepository(this._db);

  final AppDatabase _db;

  static const String _bakingWeekdaysKey = 'generator_baking_weekdays';
  static const String _minRatingThresholdKey = 'generator_min_rating_threshold';

  @override
  Stream<GeneratorSettings> watchSettings() {
    final settingsStream = _db.select(_db.generatorSettingsTables).watch();
    final profilesStream = _db.select(_db.generatorDayProfilesTables).watch();
    final templatesStream = _db.select(_db.generatorTemplatesTables).watch();
    final appSettingsStream = _db.select(_db.appSettings).watch();

    return Stream.multi((controller) {
      void emitSettings() async {
        try {
          final settings = await getSettings();
          controller.add(settings);
        } catch (e, st) {
          controller.addError(e, st);
        }
      }

      final sub1 = settingsStream.listen((_) => emitSettings());
      final sub2 = profilesStream.listen((_) => emitSettings());
      final sub3 = templatesStream.listen((_) => emitSettings());
      final sub4 = appSettingsStream.listen((_) => emitSettings());

      emitSettings();

      controller.onCancel = () {
        sub1.cancel();
        sub2.cancel();
        sub3.cancel();
        sub4.cancel();
      };
    });
  }

  @override
  Future<GeneratorSettings> getSettings() async {
    final settingRow = await (_db.select(_db.generatorSettingsTables)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();

    final windowDays = settingRow?.repetitionWindowDays ?? 14;

    final bakingRow = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(_bakingWeekdaysKey)))
        .getSingleOrNull();
    final bakingWeekdays = bakingRow != null
        ? (jsonDecode(bakingRow.value) as List<dynamic>)
            .map((e) => e as int)
            .toSet()
        : const {6, 7};

    final thresholdRow = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(_minRatingThresholdKey)))
        .getSingleOrNull();
    final minThreshold = thresholdRow != null
        ? int.tryParse(thresholdRow.value) ?? 0
        : 0;

    final profileRows = await _db.select(_db.generatorDayProfilesTables).get();
    final templateRows = await _db.select(_db.generatorTemplatesTables).get();

    final dayProfiles = <int, DayProfile>{};

    for (final row in profileRows) {
      final lunchRoles =
          (jsonDecode(row.lunchRolesJson) as List<dynamic>? ?? const ['main'])
              .map((e) => DishRole.fromJson(e.toString()))
              .toSet();
      final dinnerRoles =
          (jsonDecode(row.dinnerRolesJson) as List<dynamic>? ?? const ['main'])
              .map((e) => DishRole.fromJson(e.toString()))
              .toSet();

      dayProfiles[row.weekday] = DayProfile(
        weekday: row.weekday,
        mode: DayMode.fromJson(row.mode),
        lunchRoles: lunchRoles.isNotEmpty ? lunchRoles : {DishRole.main},
        dinnerRoles: dinnerRoles.isNotEmpty ? dinnerRoles : {DishRole.main},
        templatePools: {},
      );
    }

    final pools = <int, Map<MealSlot, List<String>>>{};
    for (final tRow in templateRows) {
      pools.putIfAbsent(tRow.weekday, () => {});
      final slot = MealSlot.fromJson(tRow.slot);
      pools[tRow.weekday]!.putIfAbsent(slot, () => []).add(tRow.recipeId);
    }

    for (final entry in pools.entries) {
      final weekday = entry.key;
      final existing = dayProfiles[weekday] ?? DayProfile(weekday: weekday);
      dayProfiles[weekday] = existing.copyWith(templatePools: entry.value);
    }

    return GeneratorSettings(
      repetitionWindowDays: windowDays,
      dayProfiles: dayProfiles,
      bakingWeekdays: bakingWeekdays,
      minRatingThreshold: minThreshold,
    );
  }

  @override
  Future<void> setRepetitionWindowDays(int days) async {
    await _db.into(_db.generatorSettingsTables).insertOnConflictUpdate(
          GeneratorSettingsTablesCompanion(
            id: const Value(1),
            repetitionWindowDays: Value(days),
          ),
        );
  }

  Future<void> setBakingWeekdays(Set<int> weekdays) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: Value(_bakingWeekdaysKey),
            value: Value(jsonEncode(weekdays.toList())),
          ),
        );
  }

  Future<void> setMinRatingThreshold(int threshold) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: Value(_minRatingThresholdKey),
            value: Value(threshold.toString()),
          ),
        );
  }

  @override
  Future<void> saveDayProfile(DayProfile profile) async {
    await _db.transaction(() async {
      await _db.into(_db.generatorDayProfilesTables).insertOnConflictUpdate(
            GeneratorDayProfilesTablesCompanion(
              weekday: Value(profile.weekday),
              mode: Value(profile.mode.toJson()),
              lunchRolesJson: Value(
                jsonEncode(profile.lunchRoles.map((r) => r.toJson()).toList()),
              ),
              dinnerRolesJson: Value(
                jsonEncode(profile.dinnerRoles.map((r) => r.toJson()).toList()),
              ),
            ),
          );

      await (_db.delete(_db.generatorTemplatesTables)
            ..where((t) => t.weekday.equals(profile.weekday)))
          .go();

      for (final entry in profile.templatePools.entries) {
        final slot = entry.key;
        for (final recipeId in entry.value) {
          await _db.into(_db.generatorTemplatesTables).insert(
                GeneratorTemplatesTablesCompanion.insert(
                  weekday: profile.weekday,
                  slot: slot.toJson(),
                  recipeId: recipeId,
                ),
              );
        }
      }
    });
  }

  @override
  Future<void> setTemplatePool(
    int weekday,
    MealSlot slot,
    List<String> recipeIds,
  ) async {
    await _db.transaction(() async {
      await (_db.delete(_db.generatorTemplatesTables)
            ..where(
              (t) =>
                  t.weekday.equals(weekday) & t.slot.equals(slot.toJson()),
            ))
          .go();

      for (final recipeId in recipeIds) {
        await _db.into(_db.generatorTemplatesTables).insert(
              GeneratorTemplatesTablesCompanion.insert(
                weekday: weekday,
                slot: slot.toJson(),
                recipeId: recipeId,
              ),
            );
      }
    });
  }
}
