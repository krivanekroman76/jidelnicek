import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/date_utils.dart';
import '../domain/shop_schedule.dart';
import '../domain/shop_schedule_repository.dart';

/// Local Drift-backed implementation of [ShopScheduleRepository].
class DriftShopScheduleRepository implements ShopScheduleRepository {
  DriftShopScheduleRepository(this._db);

  final AppDatabase _db;

  static const String _holidaysEnabledKey = 'shop_schedule_public_holidays_enabled';

  @override
  Stream<ShopSchedule> watchSchedule() {
    final weekdaysStream = _db.select(_db.shopClosedWeekdays).watch();
    final datesStream = _db.select(_db.shopClosedDates).watch();
    final settingsStream = _db.select(_db.appSettings).watch();

    return Stream.multi((controller) {
      void emitSchedule() async {
        try {
          final schedule = await getSchedule();
          controller.add(schedule);
        } catch (e, st) {
          controller.addError(e, st);
        }
      }

      final sub1 = weekdaysStream.listen((_) => emitSchedule());
      final sub2 = datesStream.listen((_) => emitSchedule());
      final sub3 = settingsStream.listen((_) => emitSchedule());

      emitSchedule();

      controller.onCancel = () {
        sub1.cancel();
        sub2.cancel();
        sub3.cancel();
      };
    });
  }

  @override
  Future<ShopSchedule> getSchedule() async {
    final weekdayRows = await _db.select(_db.shopClosedWeekdays).get();
    final dateRows = await (_db.select(_db.shopClosedDates)
          ..orderBy([(t) => OrderingTerm.asc(t.date)]))
        .get();
    final settingRow = await (_db.select(_db.appSettings)
          ..where((t) => t.key.equals(_holidaysEnabledKey)))
        .getSingleOrNull();
    final holidaysEnabled = settingRow == null || settingRow.value != 'false';

    return _buildSchedule(weekdayRows, dateRows, holidaysEnabled);
  }

  @override
  Future<void> setClosedWeekdays(Set<int> weekdays) async {
    await _db.transaction(() async {
      await _db.delete(_db.shopClosedWeekdays).go();
      for (final w in weekdays) {
        await _db
            .into(_db.shopClosedWeekdays)
            .insert(ShopClosedWeekdayRow(weekday: w));
      }
    });
  }

  @override
  Future<void> setPublicHolidaysEnabled(bool enabled) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: Value(_holidaysEnabledKey),
            value: Value(enabled.toString()),
          ),
        );
  }

  @override
  Future<void> addClosedDate(ShopClosedDate closedDate) async {
    await _db.into(_db.shopClosedDates).insertOnConflictUpdate(
          ShopClosedDatesCompanion(
            id: Value(closedDate.id),
            date: Value(AppDateUtils.toStorageDate(closedDate.date)),
            name: Value(closedDate.name),
          ),
        );
  }

  @override
  Future<void> removeClosedDate(String id) async {
    await (_db.delete(_db.shopClosedDates)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> setClosedDates(List<ShopClosedDate> closedDates) async {
    await _db.transaction(() async {
      await _db.delete(_db.shopClosedDates).go();
      for (final cd in closedDates) {
        await _db.into(_db.shopClosedDates).insert(
              ShopClosedDatesCompanion(
                id: Value(cd.id),
                date: Value(AppDateUtils.toStorageDate(cd.date)),
                name: Value(cd.name),
              ),
            );
      }
    });
  }

  ShopSchedule _buildSchedule(
    List<ShopClosedWeekdayRow> weekdayRows,
    List<ShopClosedDateRow> dateRows,
    bool holidaysEnabled,
  ) {
    final closedWeekdays = weekdayRows.isEmpty
        ? const {7}
        : weekdayRows.map((r) => r.weekday).toSet();

    final closedDates = dateRows
        .map(
          (r) => ShopClosedDate(
            id: r.id,
            date: AppDateUtils.fromStorageDate(r.date),
            name: r.name,
          ),
        )
        .toList();

    return ShopSchedule(
      closedWeekdays: closedWeekdays,
      closedDates: closedDates,
      publicHolidaysEnabled: holidaysEnabled,
    );
  }
}
