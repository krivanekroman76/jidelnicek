import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/batch.dart';
import '../domain/batch_repository.dart';
import 'drift_batch_repository.dart';

/// Provides the active [BatchRepository] implementation.
final batchRepositoryProvider = Provider<BatchRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftBatchRepository(db);
});

/// Streams all prepared recipe batches.
final batchesStreamProvider = StreamProvider<List<Batch>>((ref) {
  return ref.watch(batchRepositoryProvider).watchBatches();
});
