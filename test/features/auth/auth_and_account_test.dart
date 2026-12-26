import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/firebase/firebase_providers.dart';
import 'package:jidelnicek/features/auth/data/auth_providers.dart';
import 'package:jidelnicek/features/auth/data/user_profile_providers.dart';
import 'package:jidelnicek/features/auth/domain/auth_repository.dart';
import 'package:jidelnicek/features/auth/domain/user_profile.dart';
import 'package:jidelnicek/features/auth/domain/user_profile_repository.dart';
import 'package:jidelnicek/features/auth/presentation/account_screen.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({AuthUser? initialUser}) : _currentUser = initialUser {
    _controller = StreamController<AuthUser?>.broadcast(
      onListen: () => _controller.add(_currentUser),
    );
  }

  AuthUser? _currentUser;
  late final StreamController<AuthUser?> _controller;

  @override
  Stream<AuthUser?> watchAuthState() => _controller.stream;

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  Future<AuthUser?> signInWithGoogle() async {
    _currentUser = const AuthUser(
      uid: 'fake_uid_123',
      displayName: 'Test User',
      photoUrl: null,
    );
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<AuthUser?> signInWithEmailAndPassword(String email, String password) async {
    _currentUser = AuthUser(
      uid: 'fake_uid_123',
      displayName: email.split('@').first,
      photoUrl: null,
    );
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<AuthUser?> registerWithEmailAndPassword(String email, String password) async {
    _currentUser = AuthUser(
      uid: 'fake_uid_123',
      displayName: email.split('@').first,
      photoUrl: null,
    );
    _controller.add(_currentUser);
    return _currentUser;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<void> sendEmailVerification() async {}

  @override
  bool get isEmailVerified => true;

  @override
  Future<void> signOut() async {
    _currentUser = null;
    _controller.add(null);
  }

  void dispose() {
    _controller.close();
  }
}

class FakeUserProfileRepository implements UserProfileRepository {
  @override
  Future<void> syncUserProfile(AuthUser user) async {}
}

void main() {
  test('buildUserProfileMap trims and enforces field length limits without email', () {
    final longName = 'A' * 150;
    final longPhoto = 'https://example.com/${'B' * 600}';
    final user = AuthUser(
      uid: 'u1',
      displayName: longName,
      photoUrl: longPhoto,
    );

    final timestamp = DateTime(2026, 4, 6);
    final map = buildUserProfileMap(user, isNewUser: true, timestamp: timestamp);

    expect(map.containsKey('email'), isFalse);
    expect((map['displayName'] as String).length, 100);
    expect((map['photoUrl'] as String).length, 500);
    expect(map['lastLoginAt'], timestamp);
    expect(map['createdAt'], timestamp);
  });

  testWidgets('AccountScreen displays unavailable state when Firebase is off', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          firebaseAvailableProvider.overrideWithValue(false),
        ],
        child: const MaterialApp(
          home: AccountScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('lokálním režimu'), findsOneWidget);
  });

  testWidgets('AccountScreen handles sign-in and sign-out flow with FakeAuthRepository', (tester) async {
    final fakeAuth = FakeAuthRepository();
    addTearDown(fakeAuth.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          firebaseAvailableProvider.overrideWithValue(true),
          authRepositoryProvider.overrideWithValue(fakeAuth),
          userProfileRepositoryProvider.overrideWithValue(FakeUserProfileRepository()),
        ],
        child: const MaterialApp(
          home: AccountScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Initially signed out
    expect(find.text('Přihlásit se přes Google'), findsOneWidget);

    // Tap sign in
    await tester.tap(find.text('Přihlásit se přes Google'));
    await tester.pumpAndSettle();

    // Now signed in as Test User
    expect(find.text('Test User'), findsOneWidget);
    expect(find.text('Odhlásit se'), findsOneWidget);

    // Tap sign out
    await tester.tap(find.text('Odhlásit se'));
    await tester.pumpAndSettle();

    // Signed out again
    expect(find.text('Přihlásit se přes Google'), findsOneWidget);
  });
}
