import 'shopping_item.dart';

/// Contract for persisting and observing shopping list items.
abstract interface class ShoppingRepository {
  /// Emits all stored shopping items whenever changes occur.
  Stream<List<ShoppingItem>> watchItems();

  /// Returns all stored shopping items.
  Future<List<ShoppingItem>> getItems();

  /// Inserts or updates a single [item].
  Future<void> saveItem(ShoppingItem item);

  /// Updates the checked state of the item with [id].
  Future<void> setItemChecked(String id, bool checked);

  /// Deletes the item with [id].
  Future<void> deleteItem(String id);

  /// Removes all items currently marked as checked.
  Future<void> clearChecked();
}
