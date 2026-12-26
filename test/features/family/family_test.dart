import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/firebase/firebase_providers.dart';
import 'package:jidelnicek/features/auth/data/auth_providers.dart';
import 'package:jidelnicek/features/auth/domain/auth_repository.dart';
import 'package:jidelnicek/features/family/data/family_providers.dart';
import 'package:jidelnicek/features/family/domain/family.dart';
import 'package:jidelnicek/features/family/domain/family_repository.dart';
import 'package:jidelnicek/features/family/domain/invite_code_utils.dart';
import 'package:jidelnicek/features/family/presentation/family_screen.dart';
import '../auth/auth_and_account_test.dart';

class FakeFamilyRepository implements FamilyRepository {
  FakeFamilyRepository({this.family, this.members = const []}) {
    _familyController = StreamController<Family?>.broadcast(
      onListen: () => _familyController.add(family),
    );
    _membersController = StreamController<List<FamilyMember>>.broadcast(
      onListen: () => _membersController.add(members),
    );
  }

  Family? family;
  List<FamilyMember> members;
  late final StreamController<Family?> _familyController;
  late final StreamController<List<FamilyMember>> _membersController;

  void updateState(Family? f, List<FamilyMember> m) {
    family = f;
    members = m;
    _familyController.add(family);
    _membersController.add(members);
  }

  @override
  Stream<Family?> watchMyFamily() {
    return _familyController.stream;
  }

  @override
  Stream<FamilyInvite?> watchActiveInvite() => Stream.value(null);

  @override
  Future<String> createFamily(String name) async {
    family = Family(id: 'f1', name: name, ownerUid: 'fake_uid_123', createdAt: DateTime.now());
    members = [
      FamilyMember(
        uid: 'fake_uid_123',
        role: FamilyRole.owner,
        displayName: 'Test User',
        joinedAt: DateTime.now(),
      ),
    ];
    _familyController.add(family);
    _membersController.add(members);
    return 'f1';
  }

  @override
  Stream<List<FamilyMember>> watchMembers() => _membersController.stream;

  @override
  Future<String> createInvite() async => 'ABCDE23456';

  @override
  Future<void> revokeInvite() async {}

  @override
  Future<void> joinFamily(String code) async {}

  @override
  Future<void> leaveFamily() async {
    family = null;
    members = [];
    _familyController.add(null);
    _membersController.add([]);
  }

  @override
  Future<void> removeMember(String uid) async {
    members = members.where((m) => m.uid != uid).toList();
    _membersController.add(members);
  }

  @override
  Future<void> deleteFamily() async {
    family = null;
    members = [];
    _familyController.add(null);
    _membersController.add([]);
  }

  void dispose() {
    _familyController.close();
    _membersController.close();
  }
}

void main() {
  test('InviteCodeUtils generate, normalize, format, and expiry checks work correctly', () {
    final code = InviteCodeUtils.generateCode();
    expect(code.length, 10);

    const messy = ' abcde-fghij ';
    final normalized = InviteCodeUtils.normalizeCode(messy);
    expect(normalized, 'ABCDEFGHIJ');

    final formatted = InviteCodeUtils.formatCode('ABCDEFGHIJ');
    expect(formatted, 'ABCDE-FGHIJ');

    final now = DateTime(2026, 4, 6, 12, 0);
    final expiredTime = DateTime(2026, 4, 5, 12, 0);
    final futureTime = DateTime(2026, 4, 7, 12, 0);

    expect(InviteCodeUtils.isExpired(expiredTime, now: now), isTrue);
    expect(InviteCodeUtils.isExpired(futureTime, now: now), isFalse);
  });

  testWidgets('FamilyScreen shows sign in prompt when user is null', (tester) async {
    final fakeAuth = FakeAuthRepository(initialUser: null);
    addTearDown(fakeAuth.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          firebaseAvailableProvider.overrideWithValue(true),
          authRepositoryProvider.overrideWithValue(fakeAuth),
        ],
        child: const MaterialApp(
          home: FamilyScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pro rodinné sdílení musíte být přihlášeni.'), findsOneWidget);
  });

  testWidgets('FamilyScreen shows create/join family view when user has no family', (tester) async {
    final fakeAuth = FakeAuthRepository(
      initialUser: const AuthUser(uid: 'fake_uid_123', displayName: 'Test User'),
    );
    addTearDown(fakeAuth.dispose);

    final fakeFamily = FakeFamilyRepository(family: null);
    addTearDown(fakeFamily.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          firebaseAvailableProvider.overrideWithValue(true),
          authRepositoryProvider.overrideWithValue(fakeAuth),
          familyRepositoryProvider.overrideWithValue(fakeFamily),
        ],
        child: const MaterialApp(
          home: FamilyScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Nejste členem žádné rodiny'), findsOneWidget);
    expect(find.text('Vytvořit rodinu'), findsOneWidget);
  });
}
