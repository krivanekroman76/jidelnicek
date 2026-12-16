import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_profile_repository.dart';

class DriftPerishableProfileRepository implements PerishableProfileRepository {
  DriftPerishableProfileRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<PerishableProfile>> watchProfiles() {
    final query = _db.select(_db.perishableProfiles)
      ..orderBy([(t) => OrderingTerm.asc(t.displayName)]);
    return query.watch().map((rows) => rows.map(_mapRow).toList());
  }

  @override
  Future<List<PerishableProfile>> getProfiles() async {
    final query = _db.select(_db.perishableProfiles)
      ..orderBy([(t) => OrderingTerm.asc(t.displayName)]);
    final rows = await query.get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<void> saveProfile(PerishableProfile profile) async {
    await _db.into(_db.perishableProfiles).insertOnConflictUpdate(
          PerishableProfilesCompanion(
            normalizedName: Value(profile.normalizedName),
            displayName: Value(profile.displayName),
            defaultUsableDays: Value(profile.defaultUsableDays),
            defaultFreshDays: Value(profile.defaultFreshDays),
          ),
        );
  }

  @override
  Future<void> addProfiles(List<PerishableProfile> profiles) async {
    await _db.transaction(() async {
      for (final p in profiles) {
        await saveProfile(p);
      }
    });
  }

  @override
  Future<void> deleteProfile(String normalizedName) async {
    await (_db.delete(_db.perishableProfiles)
          ..where((t) => t.normalizedName.equals(normalizedName)))
        .go();
  }

  PerishableProfile _mapRow(PerishableProfileRow row) {
    return PerishableProfile(
      normalizedName: row.normalizedName,
      displayName: row.displayName,
      defaultUsableDays: row.defaultUsableDays,
      defaultFreshDays: row.defaultFreshDays,
    );
  }
}
