import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/unit_converter.dart';
import '../../recipes/domain/ingredient.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_repository.dart';

/// Local Drift-backed implementation of [InventoryRepository].
class DriftInventoryRepository implements InventoryRepository {
  DriftInventoryRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<InventoryItem>> watchItems() {
    final query = _db.select(_db.inventoryItems)
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return query.watch().map((rows) => rows.map(_mapItem).toList());
  }

  @override
  Future<List<InventoryItem>> getItems() async {
    final query = _db.select(_db.inventoryItems)
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    final rows = await query.get();
    return rows.map(_mapItem).toList();
  }

  @override
  Future<void> saveItem(InventoryItem item) async {
    await _db.into(_db.inventoryItems).insertOnConflictUpdate(
          InventoryItemsCompanion(
            id: Value(item.id),
            schemaVersion: Value(1),
            name: Value(item.name.trim()),
            amount: Value(item.amount),
            unit: Value(item.unit.toJson()),
            note: Value(item.note),
            updatedAt: Value(AppDateUtils.dateOnly(item.updatedAt)),
          ),
        );
  }

  @override
  Future<void> adjustAmount(String id, double delta) async {
    await _db.transaction(() async {
      final query = _db.select(_db.inventoryItems)..where((t) => t.id.equals(id));
      final row = await query.getSingleOrNull();
      if (row == null) return;

      final newAmount = (row.amount + delta).clamp(0.0, double.infinity);
      await (_db.update(_db.inventoryItems)..where((t) => t.id.equals(id)))
          .write(InventoryItemsCompanion(amount: Value(newAmount)));
    });
  }

  @override
  Future<void> deleteItem(String id) async {
    await (_db.delete(_db.inventoryItems)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> addPurchasedItems(List<InventoryItem> items) async {
    if (items.isEmpty) return;

    await _db.transaction(() async {
      final currentRows = await _db.select(_db.inventoryItems).get();
      final currentItems = currentRows.map(_mapItem).toList();

      for (final newItem in items) {
        final normNewName = UnitConverter.normalizeName(newItem.name);
        InventoryItem? matched;

        for (final existing in currentItems) {
          final normExistingName = UnitConverter.normalizeName(existing.name);
          if (normNewName == normExistingName &&
              UnitConverter.areUnitsCompatible(newItem.unit, existing.unit)) {
            matched = existing;
            break;
          }
        }

        if (matched != null) {
          final convertedAmount = UnitConverter.convertUnitAmount(
            newItem.amount,
            newItem.unit,
            matched.unit,
          );
          final updatedItem = matched.copyWith(
            amount: matched.amount + convertedAmount,
            updatedAt: DateTime.now(),
          );
          await saveItem(updatedItem);
        } else {
          final brandNew = newItem.copyWith(
            id: newItem.id.isEmpty ? IdGenerator.nextId() : newItem.id,
            updatedAt: DateTime.now(),
          );
          await saveItem(brandNew);
        }
      }
    });
  }

  InventoryItem _mapItem(InventoryItemRow row) {
    return InventoryItem(
      id: row.id,
      name: row.name,
      amount: row.amount,
      unit: IngredientUnit.fromJson(row.unit),
      note: row.note,
      updatedAt: row.updatedAt,
    );
  }
}
