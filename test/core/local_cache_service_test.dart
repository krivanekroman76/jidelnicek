import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/database/app_database.dart';
import 'package:jidelnicek/core/database/local_cache_service.dart';
import 'package:jidelnicek/features/auth/domain/auth_repository.dart';
import 'package:jidelnicek/features/family/domain/family.dart';

void main() {
  late AppDatabase db;
  late LocalCacheService cacheService;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    cacheService = LocalCacheService(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('LocalCacheService saves and retrieves cached AuthUser', () async {
    const user = AuthUser(
      uid: 'u_test_1',
      displayName: 'Jan Novák',
      photoUrl: 'https://example.com/avatar.jpg',
    );

    expect(await cacheService.getCachedUser(), isNull);

    await cacheService.saveCachedUser(user);
    final cached = await cacheService.getCachedUser();

    expect(cached, equals(user));

    await cacheService.saveCachedUser(null);
    expect(await cacheService.getCachedUser(), isNull);
  });

  test('LocalCacheService saves and retrieves cached Family and FamilyMembers', () async {
    final now = DateTime(2026, 4, 6, 12, 0);
    final family = Family(
      id: 'f_test_1',
      name: 'Novákovi',
      ownerUid: 'u_test_1',
      createdAt: now,
    );

    final members = [
      FamilyMember(
        uid: 'u_test_1',
        role: FamilyRole.owner,
        displayName: 'Jan Novák',
        joinedAt: now,
      ),
    ];

    expect(await cacheService.getCachedFamily(), isNull);
    expect(await cacheService.getCachedMembers(), isEmpty);

    await cacheService.saveCachedFamily(family);
    await cacheService.saveCachedMembers(members);

    final cachedFam = await cacheService.getCachedFamily();
    final cachedMem = await cacheService.getCachedMembers();

    expect(cachedFam, equals(family));
    expect(cachedMem.length, 1);
    expect(cachedMem.first.uid, 'u_test_1');
  });
}
