import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/inventory_lot.dart';
import '../domain/inventory_lot_repository.dart';
import 'drift_inventory_lot_repository.dart';

final inventoryLotRepositoryProvider = Provider<InventoryLotRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftInventoryLotRepository(db);
});

final inventoryLotsStreamProvider = StreamProvider<List<InventoryLot>>((ref) {
  return ref.watch(inventoryLotRepositoryProvider).watchLots();
});
