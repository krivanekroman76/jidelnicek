import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../recipes/domain/ingredient.dart';
import '../domain/inventory_lot.dart';
import '../domain/inventory_lot_repository.dart';

class DriftInventoryLotRepository implements InventoryLotRepository {
  DriftInventoryLotRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<InventoryLot>> watchLots() {
    final query = _db.select(_db.inventoryLots)
      ..orderBy([(t) => OrderingTerm.asc(t.usableUntil)]);
    return query.watch().map((rows) => rows.map(_mapRow).toList());
  }

  @override
  Future<List<InventoryLot>> getLots() async {
    final query = _db.select(_db.inventoryLots)
      ..orderBy([(t) => OrderingTerm.asc(t.usableUntil)]);
    final rows = await query.get();
    return rows.map(_mapRow).toList();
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
            boughtOn: Value(lot.boughtOn),
            freshUntil: Value(lot.freshUntil),
            usableUntil: Value(lot.usableUntil),
            note: Value(lot.note),
          ),
        );
  }

  @override
  Future<void> addLots(List<InventoryLot> lots) async {
    await _db.transaction(() async {
      for (final l in lots) {
        await saveLot(l);
      }
    });
  }

  @override
  Future<void> deleteLot(String id) async {
    await (_db.delete(_db.inventoryLots)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> adjustAmount(String id, double delta) async {
    await _db.transaction(() async {
      final lot = await (_db.select(_db.inventoryLots)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (lot == null) return;
      final newAmount = (lot.amount + delta).clamp(0.0, double.infinity);
      if (newAmount == 0) {
        await deleteLot(id);
      } else {
        await (_db.update(_db.inventoryLots)..where((t) => t.id.equals(id)))
            .write(InventoryLotsCompanion(amount: Value(newAmount)));
      }
    });
  }

  InventoryLot _mapRow(InventoryLotRow row) {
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
