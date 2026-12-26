import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../family/data/family_providers.dart';
import '../domain/batch.dart';
import '../domain/batch_repository.dart';
import 'drift_batch_repository.dart';
import 'firestore_synced_batch_repository.dart';

/// Provides the active [BatchRepository] implementation.
final batchRepositoryProvider = Provider<BatchRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedBatchRepository(db, family.id);
  }
  return DriftBatchRepository(db);
});

/// Streams all prepared recipe batches.
final batchesStreamProvider = StreamProvider<List<Batch>>((ref) {
  return ref.watch(batchRepositoryProvider).watchBatches();
});
