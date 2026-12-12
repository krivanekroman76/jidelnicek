import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../planner/domain/meal_slot.dart';
import '../domain/generator_settings.dart';
import '../domain/generator_settings_repository.dart';

/// Local Drift-backed implementation of [GeneratorSettingsRepository].
class DriftGeneratorSettingsRepository implements GeneratorSettingsRepository {
  DriftGeneratorSettingsRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<GeneratorSettings> watchSettings() {
    final settingsStream = _db.select(_db.generatorSettingsTables).watch();
    final profilesStream = _db.select(_db.generatorDayProfilesTables).watch();
    final templatesStream = _db.select(_db.generatorTemplatesTables).watch();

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

      emitSettings();

      controller.onCancel = () {
        sub1.cancel();
        sub2.cancel();
        sub3.cancel();
      };
    });
  }

  @override
  Future<GeneratorSettings> getSettings() async {
    final settingRow = await (_db.select(_db.generatorSettingsTables)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();

    final windowDays = settingRow?.repetitionWindowDays ?? 14;

    final profileRows = await _db.select(_db.generatorDayProfilesTables).get();
    final templateRows = await _db.select(_db.generatorTemplatesTables).get();

    final dayProfiles = <int, DayProfile>{};

    for (final row in profileRows) {
      dayProfiles[row.weekday] = DayProfile(
        weekday: row.weekday,
        mode: DayMode.fromJson(row.mode),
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

  @override
  Future<void> saveDayProfile(DayProfile profile) async {
    await _db.transaction(() async {
      await _db.into(_db.generatorDayProfilesTables).insertOnConflictUpdate(
            GeneratorDayProfilesTablesCompanion(
              weekday: Value(profile.weekday),
              mode: Value(profile.mode.toJson()),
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
