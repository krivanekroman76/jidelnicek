import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../family/data/family_providers.dart';
import '../domain/inventory_lot.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_repository.dart';
import 'drift_perishable_repository.dart';
import 'firestore_synced_perishable_repository.dart';

/// Provides the active [PerishableRepository] implementation.
final perishableRepositoryProvider = Provider<PerishableRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedPerishableRepository(db, family.id);
  }
  return DriftPerishableRepository(db);
});

/// Streams all perishable profiles.
final perishableProfilesStreamProvider =
    StreamProvider<List<PerishableProfile>>((ref) {
  return ref.watch(perishableRepositoryProvider).watchProfiles();
});

/// Streams all active inventory lots sorted by usableUntil date.
final inventoryLotsStreamProvider = StreamProvider<List<InventoryLot>>((ref) {
  return ref.watch(perishableRepositoryProvider).watchLots();
});
