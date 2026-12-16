import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/inventory_lot.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_repository.dart';
import 'drift_perishable_repository.dart';

/// Provides the active [PerishableRepository] implementation.
final perishableRepositoryProvider = Provider<PerishableRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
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
