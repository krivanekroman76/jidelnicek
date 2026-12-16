import 'batch.dart';

/// Contract for persisting and observing prepared recipe batches.
abstract interface class BatchRepository {
  /// Emits all batches.
  Stream<List<Batch>> watchBatches();

  /// Gets all batches.
  Future<List<Batch>> getBatches();

  /// Saves a batch.
  Future<void> saveBatch(Batch batch);

  /// Deletes a batch by [id].
  Future<void> deleteBatch(String id);
}
