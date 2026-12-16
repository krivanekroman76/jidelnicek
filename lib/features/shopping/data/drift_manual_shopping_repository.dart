import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../recipes/domain/ingredient.dart';
import '../domain/manual_shopping_item.dart';
import '../domain/manual_shopping_repository.dart';

class DriftManualShoppingRepository implements ManualShoppingRepository {
  DriftManualShoppingRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<ManualShoppingItem>> watchItems() {
    final query = _db.select(_db.manualShoppingItems)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return query.watch().map((rows) => rows.map(_mapRow).toList());
  }

  @override
  Future<List<ManualShoppingItem>> getItems() async {
    final query = _db.select(_db.manualShoppingItems)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    final rows = await query.get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<void> saveItem(ManualShoppingItem item) async {
    await _db.into(_db.manualShoppingItems).insertOnConflictUpdate(
          ManualShoppingItemsCompanion(
            id: Value(item.id),
            name: Value(item.name),
            amount: Value(item.amount),
            unit: Value(item.unit?.toJson()),
            note: Value(item.note),
            createdAt: Value(item.createdAt),
            checked: Value(item.checked),
          ),
        );
  }

  @override
  Future<void> deleteItem(String id) async {
    await (_db.delete(_db.manualShoppingItems)..where((t) => t.id.equals(id)))
        .go();
  }

  @override
  Future<void> setChecked(String id, bool checked) async {
    await (_db.update(_db.manualShoppingItems)..where((t) => t.id.equals(id)))
        .write(
      ManualShoppingItemsCompanion(checked: Value(checked)),
    );
  }

  ManualShoppingItem _mapRow(ManualShoppingItemRow row) {
    return ManualShoppingItem(
      id: row.id,
      name: row.name,
      amount: row.amount,
      unit: row.unit != null ? IngredientUnit.fromJson(row.unit!) : null,
      note: row.note,
      createdAt: row.createdAt,
      checked: row.checked,
    );
  }
}
