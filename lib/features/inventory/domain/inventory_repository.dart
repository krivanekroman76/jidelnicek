import 'inventory_item.dart';

/// Contract for persisting and observing pantry inventory items.
abstract interface class InventoryRepository {
  /// Emits the list of inventory items sorted by name whenever changes occur.
  Stream<List<InventoryItem>> watchItems();

  /// Gets all stored inventory items.
  Future<List<InventoryItem>> getItems();

  /// Inserts or updates an [InventoryItem].
  Future<void> saveItem(InventoryItem item);

  /// Adjusts the amount of an item by [delta] (positive or negative).
  Future<void> adjustAmount(String id, double delta);

  /// Deletes the inventory item with [id].
  Future<void> deleteItem(String id);

  /// Adds purchased items into inventory in a single transaction.
  /// If a matching item (same normalized name & compatible unit) exists,
  /// converts unit and adds to its amount; otherwise creates a new item.
  Future<void> addPurchasedItems(List<InventoryItem> items);
}
