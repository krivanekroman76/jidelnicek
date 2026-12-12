import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/date_utils.dart';
import '../../recipes/domain/ingredient.dart';
import '../domain/shopping_item.dart';
import '../domain/shopping_repository.dart';

/// Local Drift-backed implementation of [ShoppingRepository].
class DriftShoppingRepository implements ShoppingRepository {
  DriftShoppingRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ShoppingItem>> watchItems() {
    final query = _db.select(_db.shoppingItems)
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    return query.watch().map((rows) => rows.map(_mapItem).toList());
  }

  @override
  Future<List<ShoppingItem>> getItems() async {
    final query = _db.select(_db.shoppingItems)
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);
    final rows = await query.get();
    return rows.map(_mapItem).toList();
  }

  @override
  Future<void> saveItem(ShoppingItem item) async {
    await _db.into(_db.shoppingItems).insertOnConflictUpdate(
          ShoppingItemsCompanion(
            id: Value(item.id),
            schemaVersion: Value(item.schemaVersion),
            name: Value(item.name),
            amount: Value(item.amount),
            unit: Value(item.unit.toJson()),
            checked: Value(item.checked),
            sourceDate: Value(
              item.sourceDate != null
                  ? AppDateUtils.toStorageDate(item.sourceDate!)
                  : null,
            ),
          ),
        );
  }

  @override
  Future<void> setItemChecked(String id, bool checked) async {
    await (_db.update(_db.shoppingItems)..where((t) => t.id.equals(id)))
        .write(ShoppingItemsCompanion(checked: Value(checked)));
  }

  @override
  Future<void> deleteItem(String id) async {
    await (_db.delete(_db.shoppingItems)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> clearChecked() async {
    await (_db.delete(_db.shoppingItems)..where((t) => t.checked.equals(true)))
        .go();
  }

  ShoppingItem _mapItem(ShoppingItemRow row) {
    return ShoppingItem(
      id: row.id,
      schemaVersion: row.schemaVersion,
      name: row.name,
      amount: row.amount,
      unit: IngredientUnit.fromJson(row.unit),
      checked: row.checked,
      sourceDate: row.sourceDate != null
          ? AppDateUtils.fromStorageDate(row.sourceDate!)
          : null,
    );
  }
}
