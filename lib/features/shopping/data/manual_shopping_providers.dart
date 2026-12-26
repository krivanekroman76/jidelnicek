import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../family/data/family_providers.dart';
import '../domain/manual_shopping_repository.dart';
import 'drift_manual_shopping_repository.dart';
import 'firestore_synced_manual_shopping_repository.dart';
import '../domain/manual_shopping_item.dart';

final manualShoppingRepositoryProvider =
    Provider<ManualShoppingRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedManualShoppingRepository(db, family.id);
  }
  return DriftManualShoppingRepository(db);
});

final manualShoppingStreamProvider =
    StreamProvider<List<ManualShoppingItem>>((ref) {
  return ref.watch(manualShoppingRepositoryProvider).watchItems();
});
