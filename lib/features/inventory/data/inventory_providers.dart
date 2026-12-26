import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../family/data/family_providers.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_repository.dart';
import 'drift_inventory_repository.dart';
import 'firestore_synced_inventory_repository.dart';

/// Provides the active [InventoryRepository] implementation.
final inventoryRepositoryProvider = Provider<InventoryRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedInventoryRepository(db, family.id);
  }
  return DriftInventoryRepository(db);
});

/// Streams all stored inventory items.
final inventoryListProvider = StreamProvider<List<InventoryItem>>((ref) {
  return ref.watch(inventoryRepositoryProvider).watchItems();
});

/// Search query notifier for filtering inventory items in the UI.
class InventorySearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String query) {
    state = query;
  }
}

final inventorySearchQueryProvider =
    NotifierProvider<InventorySearchQueryNotifier, String>(
  InventorySearchQueryNotifier.new,
);
