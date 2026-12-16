import 'package:drift/drift.dart' hide Batch;

import '../../../core/database/app_database.dart';
import '../../../core/utils/date_utils.dart';
import '../domain/batch.dart' as domain;
import '../domain/batch_repository.dart';

/// Local Drift-backed implementation of [BatchRepository].
class DriftBatchRepository implements BatchRepository {
  DriftBatchRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<domain.Batch>> watchBatches() {
    final query = _db.select(_db.batches)
      ..orderBy([(t) => OrderingTerm.asc(t.prepDate)]);
    return query.watch().map((rows) => rows.map(_mapBatch).toList());
  }

  @override
  Future<List<domain.Batch>> getBatches() async {
    final query = _db.select(_db.batches)
      ..orderBy([(t) => OrderingTerm.asc(t.prepDate)]);
    final rows = await query.get();
    return rows.map(_mapBatch).toList();
  }

  @override
  Future<void> saveBatch(domain.Batch batch) async {
    await _db.into(_db.batches).insertOnConflictUpdate(
          BatchesCompanion(
            id: Value(batch.id),
            recipeId: Value(batch.recipeId),
            prepDate: Value(AppDateUtils.dateOnly(batch.prepDate)),
            lastEdibleDate: Value(AppDateUtils.dateOnly(batch.lastEdibleDate)),
          ),
        );
  }

  @override
  Future<void> deleteBatch(String id) async {
    await (_db.delete(_db.batches)..where((t) => t.id.equals(id))).go();
  }

  domain.Batch _mapBatch(BatchRow row) {
    return domain.Batch(
      id: row.id,
      recipeId: row.recipeId,
      prepDate: row.prepDate,
      lastEdibleDate: row.lastEdibleDate,
    );
  }
}
