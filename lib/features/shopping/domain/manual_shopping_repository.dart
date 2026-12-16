import 'manual_shopping_item.dart';

abstract interface class ManualShoppingRepository {
  Stream<List<ManualShoppingItem>> watchItems();
  Future<List<ManualShoppingItem>> getItems();
  Future<void> saveItem(ManualShoppingItem item);
  Future<void> deleteItem(String id);
  Future<void> setChecked(String id, bool checked);
}
