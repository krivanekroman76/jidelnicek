import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/date_utils.dart';
import '../../recipes/domain/ingredient.dart';
import '../domain/inventory_lot.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_repository.dart';

/// Local Drift-backed implementation of [PerishableRepository].
class DriftPerishableRepository implements PerishableRepository {
  DriftPerishableRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<PerishableProfile>> watchProfiles() {
    final query = _db.select(_db.perishableProfiles)
      ..orderBy([(t) => OrderingTerm.asc(t.displayName)]);
    return query.watch().map((rows) => rows.map(_mapProfile).toList());
  }

  @override
  Future<List<PerishableProfile>> getProfiles() async {
    final query = _db.select(_db.perishableProfiles)
      ..orderBy([(t) => OrderingTerm.asc(t.displayName)]);
    final rows = await query.get();
    return rows.map(_mapProfile).toList();
  }

  @override
  Future<void> saveProfile(PerishableProfile profile) async {
    await _db.into(_db.perishableProfiles).insertOnConflictUpdate(
          PerishableProfilesCompanion(
            normalizedName: Value(profile.normalizedName),
            displayName: Value(profile.displayName),
            defaultUsableDays: Value(profile.defaultUsableDays),
            defaultFreshDays: Value(profile.defaultFreshDays),
          ),
        );
  }

  @override
  Future<void> deleteProfile(String normalizedName) async {
    await (_db.delete(_db.perishableProfiles)
          ..where((t) => t.normalizedName.equals(normalizedName)))
        .go();
  }

  @override
  Stream<List<InventoryLot>> watchLots() {
    final query = _db.select(_db.inventoryLots)
      ..orderBy([(t) => OrderingTerm.asc(t.usableUntil)]);
    return query.watch().map((rows) => rows.map(_mapLot).toList());
  }

  @override
  Future<List<InventoryLot>> getLots() async {
    final query = _db.select(_db.inventoryLots)
      ..orderBy([(t) => OrderingTerm.asc(t.usableUntil)]);
    final rows = await query.get();
    return rows.map(_mapLot).toList();
  }

  @override
  Future<void> saveLot(InventoryLot lot) async {
    await _db.into(_db.inventoryLots).insertOnConflictUpdate(
          InventoryLotsCompanion(
            id: Value(lot.id),
            normalizedName: Value(lot.normalizedName),
            displayName: Value(lot.displayName),
            amount: Value(lot.amount),
            unit: Value(lot.unit.toJson()),
            boughtOn: Value(AppDateUtils.dateOnly(lot.boughtOn)),
            freshUntil: Value(
              lot.freshUntil != null
                  ? AppDateUtils.dateOnly(lot.freshUntil!)
                  : null,
            ),
            usableUntil: Value(AppDateUtils.dateOnly(lot.usableUntil)),
            note: Value(lot.note),
          ),
        );
  }

  @override
  Future<void> deleteLot(String id) async {
    await (_db.delete(_db.inventoryLots)..where((t) => t.id.equals(id))).go();
  }

  PerishableProfile _mapProfile(PerishableProfileRow row) {
    return PerishableProfile(
      normalizedName: row.normalizedName,
      displayName: row.displayName,
      defaultUsableDays: row.defaultUsableDays,
      defaultFreshDays: row.defaultFreshDays,
    );
  }

  InventoryLot _mapLot(InventoryLotRow row) {
    return InventoryLot(
      id: row.id,
      normalizedName: row.normalizedName,
      displayName: row.displayName,
      amount: row.amount,
      unit: IngredientUnit.fromJson(row.unit),
      boughtOn: row.boughtOn,
      freshUntil: row.freshUntil,
      usableUntil: row.usableUntil,
      note: row.note,
    );
  }
}
