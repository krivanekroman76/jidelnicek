import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/staple.dart';
import '../domain/staple_repository.dart';

/// Local Drift-backed implementation of [StapleRepository].
class DriftStapleRepository implements StapleRepository {
  DriftStapleRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Staple>> watchStaples() {
    final query = _db.select(_db.staples)
      ..orderBy([(t) => OrderingTerm.asc(t.displayName)]);
    return query.watch().map((rows) => rows.map(_mapRow).toList());
  }

  @override
  Future<List<Staple>> getStaples() async {
    final query = _db.select(_db.staples)
      ..orderBy([(t) => OrderingTerm.asc(t.displayName)]);
    final rows = await query.get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<void> saveStaple(Staple staple) async {
    await _db.into(_db.staples).insertOnConflictUpdate(
          StaplesCompanion(
            id: Value(staple.id),
            normalizedName: Value(staple.normalizedName),
            displayName: Value(staple.displayName),
            status: Value(staple.status.toJson()),
            updatedAt: Value(staple.updatedAt),
          ),
        );
  }

  @override
  Future<void> addStaples(List<Staple> staples) async {
    await _db.transaction(() async {
      for (final s in staples) {
        await saveStaple(s);
      }
    });
  }

  @override
  Future<void> deleteStaple(String id) async {
    await (_db.delete(_db.staples)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> setStapleStatus(String id, StapleStatus status) async {
    await (_db.update(_db.staples)..where((t) => t.id.equals(id))).write(
      StaplesCompanion(
        status: Value(status.toJson()),
        updatedAt: Value(DateTime.now()),
      ),
    );
  }

  Staple _mapRow(StapleRow row) {
    return Staple(
      id: row.id,
      normalizedName: row.normalizedName,
      displayName: row.displayName,
      status: StapleStatus.fromJson(row.status),
      updatedAt: row.updatedAt,
    );
  }
}
