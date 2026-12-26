import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../auth/data/auth_providers.dart';
import '../domain/family.dart';
import '../domain/family_repository.dart';
import 'firestore_family_repository.dart';
import 'noop_family_repository.dart';

final familyRepositoryProvider = Provider<FamilyRepository>((ref) {
  final isAvailable = ref.watch(firebaseAvailableProvider);
  if (!isAvailable) {
    return NoopFamilyRepository();
  }
  final cacheService = ref.watch(localCacheServiceProvider);
  return FirestoreFamilyRepository(cacheService: cacheService);
});

final myFamilyStreamProvider = StreamProvider<Family?>((ref) {
  final authUser = ref.watch(authStateStreamProvider).asData?.value;
  if (authUser == null) {
    return Stream.value(null);
  }
  return ref.watch(familyRepositoryProvider).watchMyFamily();
});

final familyMembersStreamProvider = StreamProvider<List<FamilyMember>>((ref) {
  final authUser = ref.watch(authStateStreamProvider).asData?.value;
  if (authUser == null) {
    return Stream.value(const []);
  }
  return ref.watch(familyRepositoryProvider).watchMembers();
});

final activeInviteStreamProvider = StreamProvider<FamilyInvite?>((ref) {
  final authUser = ref.watch(authStateStreamProvider).asData?.value;
  if (authUser == null) {
    return Stream.value(null);
  }
  return ref.watch(familyRepositoryProvider).watchActiveInvite();
});
