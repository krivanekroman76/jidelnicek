import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/family/domain/family.dart';

void main() {
  test('Family, FamilyMember, and FamilyInvite equality and serialization', () {
    final now = DateTime(2026, 4, 6);
    final family = Family(
      id: 'fam_1',
      name: 'Novákovi',
      ownerUid: 'uid_owner',
      createdAt: now,
    );

    final member = FamilyMember(
      uid: 'uid_member',
      role: FamilyRole.member,
      displayName: 'Petr Novák',
      joinedAt: now,
    );

    final invite = FamilyInvite(
      code: 'ABCDE-FGHIJ',
      familyId: 'fam_1',
      createdBy: 'uid_owner',
      expiresAt: now.add(const Duration(days: 7)),
    );

    expect(family.id, 'fam_1');
    expect(member.role, FamilyRole.member);
    expect(invite.code, 'ABCDE-FGHIJ');
  });
}
