import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../family/data/family_providers.dart';
import '../domain/inventory_lot.dart';
import '../domain/inventory_lot_repository.dart';
import 'drift_inventory_lot_repository.dart';
import 'firestore_synced_inventory_lot_repository.dart';

final inventoryLotRepositoryProvider = Provider<InventoryLotRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedInventoryLotRepository(db, family.id);
  }
  return DriftInventoryLotRepository(db);
});

final inventoryLotsStreamProvider = StreamProvider<List<InventoryLot>>((ref) {
  return ref.watch(inventoryLotRepositoryProvider).watchLots();
});
