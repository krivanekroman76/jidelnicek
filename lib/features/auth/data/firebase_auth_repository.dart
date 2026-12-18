import 'package:firebase_auth/firebase_auth.dart';

import '../domain/auth_repository.dart';
import 'google_sign_in_strategy.dart';

/// Firebase-backed implementation of [AuthRepository].
class FirebaseAuthRepository implements AuthRepository {
  FirebaseAuthRepository({
    FirebaseAuth? auth,
    GoogleSignInStrategy? strategy,
  })  : _auth = auth ?? FirebaseAuth.instance,
        _strategy = strategy ?? PlatformGoogleSignInStrategy();

  final FirebaseAuth _auth;
  final GoogleSignInStrategy _strategy;

  @override
  Stream<AuthUser?> watchAuthState() {
    return _auth.authStateChanges().map(_mapUser);
  }

  @override
  AuthUser? get currentUser => _mapUser(_auth.currentUser);

  @override
  Future<AuthUser?> signInWithGoogle() async {
    final userCred = await _strategy.signIn();
    if (userCred == null || userCred.user == null) return null;
    return _mapUser(userCred.user);
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  AuthUser? _mapUser(User? user) {
    if (user == null) return null;
    return AuthUser(
      uid: user.uid,
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }
}
