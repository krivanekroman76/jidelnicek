import 'family.dart';

/// Contract for managing family groups, members, and invites.
abstract interface class FamilyRepository {
  Stream<Family?> watchMyFamily();
  Stream<List<FamilyMember>> watchMembers();
  Stream<FamilyInvite?> watchActiveInvite();
  Future<String> createFamily(String name);
  Future<String> createInvite();
  Future<void> revokeInvite();
  Future<void> joinFamily(String code);
  Future<void> leaveFamily();
  Future<void> removeMember(String uid);
  Future<void> deleteFamily();
}
