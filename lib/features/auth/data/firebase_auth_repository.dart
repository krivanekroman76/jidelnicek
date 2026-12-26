import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;

import '../../../core/database/local_cache_service.dart';
import '../domain/auth_repository.dart';
import 'google_sign_in_strategy.dart';

/// Firebase-backed implementation of [AuthRepository] with offline-first local session caching.
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    fb_auth.FirebaseAuth? auth,
    GoogleSignInStrategy? strategy,
    LocalCacheService? cacheService,
  })  : _auth = auth ?? fb_auth.FirebaseAuth.instance,
        _strategy = strategy ?? PlatformGoogleSignInStrategy(),
        _cacheService = cacheService;

  final fb_auth.FirebaseAuth _auth;
  final GoogleSignInStrategy _strategy;
  final LocalCacheService? _cacheService;

  @override
  Stream<AuthUser?> watchAuthState() {
    return Stream.multi((controller) async {
      final cachedUser = await _cacheService?.getCachedUser();
      if (cachedUser != null) {
        controller.add(cachedUser);
      }

      final sub = _auth.authStateChanges().listen((firebaseUser) {
        final user = _mapUser(firebaseUser);
        _cacheService?.saveCachedUser(user);
        controller.add(user);
      });

      controller.onCancel = () {
        sub.cancel();
      };
    });
  }

  @override
  AuthUser? get currentUser => _mapUser(_auth.currentUser);

  @override
  Future<AuthUser?> signInWithGoogle() async {
    final userCred = await _strategy.signIn();
    if (userCred == null || userCred.user == null) return null;
    final user = _mapUser(userCred.user);
    await _cacheService?.saveCachedUser(user);
    return user;
  }

  @override
  Future<AuthUser?> signInWithEmailAndPassword(String email, String password) async {
    final userCred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = _mapUser(userCred.user);
    await _cacheService?.saveCachedUser(user);
    return user;
  }

  @override
  Future<AuthUser?> registerWithEmailAndPassword(String email, String password) async {
    final userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await userCred.user?.sendEmailVerification();
    final user = _mapUser(userCred.user);
    await _cacheService?.saveCachedUser(user);
    return user;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  @override
  Future<void> sendEmailVerification() async {
    await _auth.currentUser?.sendEmailVerification();
  }

  @override
  bool get isEmailVerified => _auth.currentUser?.emailVerified ?? true;

  @override
  Future<void> signOut() async {
    await _cacheService?.saveCachedUser(null);
    await _auth.signOut();
  }

  AuthUser? _mapUser(fb_auth.User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      displayName: user.displayName ?? user.email?.split('@').first,
      photoUrl: user.photoURL,
    );
  }
}
