import 'inventory_lot.dart';

abstract interface class InventoryLotRepository {
  Stream<List<InventoryLot>> watchLots();
  Future<List<InventoryLot>> getLots();
  Future<void> saveLot(InventoryLot lot);
  Future<void> addLots(List<InventoryLot> lots);
  Future<void> deleteLot(String id);
  Future<void> adjustAmount(String id, double delta);
}
