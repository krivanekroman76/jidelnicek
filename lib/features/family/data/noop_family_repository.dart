import '../domain/family.dart';
import '../domain/family_repository.dart';

/// No-op implementation of [FamilyRepository] when Firebase is unavailable.
class NoopFamilyRepository implements FamilyRepository {
  @override
  Stream<Family?> watchMyFamily() => Stream.value(null);

  @override
  Stream<List<FamilyMember>> watchMembers() => Stream.value(const []);

  @override
  Stream<FamilyInvite?> watchActiveInvite() => Stream.value(null);

  @override
  Future<String> createFamily(String name) async => '';

  @override
  Future<String> createInvite() async => '';

  @override
  Future<void> revokeInvite() async {}

  @override
  Future<void> joinFamily(String code) async {}

  @override
  Future<void> leaveFamily() async {}

  @override
  Future<void> removeMember(String uid) async {}

  @override
  Future<void> deleteFamily() async {}
}
