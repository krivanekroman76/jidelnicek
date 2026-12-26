import 'dart:convert';
import 'package:drift/drift.dart';

import '../../features/auth/domain/auth_repository.dart';
import '../../features/family/domain/family.dart';
import 'app_database.dart';

/// Service managing persistent local caching of AuthUser and Family state in SQLite via Drift.
class LocalCacheService {
  LocalCacheService(this._db);

  final AppDatabase _db;

  static const String _userKey = 'auth_cached_user';
  static const String _familyKey = 'family_cached_family';
  static const String _membersKey = 'family_cached_members';

  // Auth User Cache
  Future<AuthUser?> getCachedUser() async {
    try {
      final row = await (_db.select(_db.appSettings)
            ..where((t) => t.key.equals(_userKey)))
          .getSingleOrNull();
      if (row == null || row.value.isEmpty) return null;
      final map = jsonDecode(row.value) as Map<String, dynamic>;
      return AuthUser(
        uid: map['uid'] as String,
        displayName: map['displayName'] as String?,
        photoUrl: map['photoUrl'] as String?,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCachedUser(AuthUser? user) async {
    if (user == null) {
      await (_db.delete(_db.appSettings)..where((t) => t.key.equals(_userKey))).go();
      return;
    }
    final map = {
      'uid': user.uid,
      'displayName': user.displayName,
      'photoUrl': user.photoUrl,
    };
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: const Value(_userKey),
            value: Value(jsonEncode(map)),
          ),
        );
  }

  // Family Cache
  Future<Family?> getCachedFamily() async {
    try {
      final row = await (_db.select(_db.appSettings)
            ..where((t) => t.key.equals(_familyKey)))
          .getSingleOrNull();
      if (row == null || row.value.isEmpty) return null;
      final map = jsonDecode(row.value) as Map<String, dynamic>;
      return Family(
        id: map['id'] as String,
        name: map['name'] as String,
        ownerUid: map['ownerUid'] as String,
        createdAt: DateTime.parse(map['createdAt'] as String),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCachedFamily(Family? family) async {
    if (family == null) {
      await (_db.delete(_db.appSettings)..where((t) => t.key.equals(_familyKey))).go();
      return;
    }
    final map = {
      'id': family.id,
      'name': family.name,
      'ownerUid': family.ownerUid,
      'createdAt': family.createdAt.toIso8601String(),
    };
    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: const Value(_familyKey),
            value: Value(jsonEncode(map)),
          ),
        );
  }

  // Members Cache
  Future<List<FamilyMember>> getCachedMembers() async {
    try {
      final row = await (_db.select(_db.appSettings)
            ..where((t) => t.key.equals(_membersKey)))
          .getSingleOrNull();
      if (row == null || row.value.isEmpty) return const [];
      final list = jsonDecode(row.value) as List<dynamic>;
      return list.map((item) {
        final map = item as Map<String, dynamic>;
        return FamilyMember(
          uid: map['uid'] as String,
          role: FamilyRole.fromJson(map['role'] as String?),
          displayName: map['displayName'] as String?,
          photoUrl: map['photoUrl'] as String?,
          joinedAt: DateTime.parse(map['joinedAt'] as String),
        );
      }).toList();
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveCachedMembers(List<FamilyMember> members) async {
    if (members.isEmpty) {
      await (_db.delete(_db.appSettings)..where((t) => t.key.equals(_membersKey))).go();
      return;
    }
    final list = members
        .map((m) => {
              'uid': m.uid,
              'role': m.role.toJson(),
              'displayName': m.displayName,
              'photoUrl': m.photoUrl,
              'joinedAt': m.joinedAt.toIso8601String(),
            })
        .toList();

    await _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion(
            key: const Value(_membersKey),
            value: Value(jsonEncode(list)),
          ),
        );
  }
}
