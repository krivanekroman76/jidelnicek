import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/settings_repository.dart';

/// Local Drift-backed implementation of [SettingsRepository].
class DriftSettingsRepository implements SettingsRepository {
  DriftSettingsRepository(this._db);

  final AppDatabase _db;

  static const String _deductionModeKey = 'inventory_deduction_mode';

  @override
  Stream<InventoryDeductionMode> watchDeductionMode() {
    final query = _db.select(_db.appSettings)
      ..where((t) => t.key.equals(_deductionModeKey));
    return query.watchSingleOrNull().map((row) {
      return InventoryDeductionMode.fromJson(row?.value);
    });
  }

  @override
  Future<InventoryDeductionMode> getDeductionMode() async {
    final query = _db.select(_db.appSettings)
      ..where((t) => t.key.equals(_deductionModeKey));
    final row = await query.getSingleOrNull();
    return InventoryDeductionMode.fromJson(row?.value);
  }

  @override
  Future<void> setDeductionMode(InventoryDeductionMode mode) async {
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: Value(_deductionModeKey),
            value: Value(mode.toJson()),
          ),
        );
  }
}
