import '../domain/auth_repository.dart';

/// No-op implementation of [AuthRepository] used when Firebase is unavailable.
class NoopAuthRepository implements AuthRepository {
  @override
  Stream<AuthUser?> watchAuthState() => Stream.value(null);

  @override
  AuthUser? get currentUser => null;

  @override
  Future<AuthUser?> signInWithGoogle() async {
    return null;
  }

  @override
  Future<AuthUser?> signInWithEmailAndPassword(String email, String password) async {
    return null;
  }

  @override
  Future<AuthUser?> registerWithEmailAndPassword(String email, String password) async {
    return null;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<void> sendEmailVerification() async {}

  @override
  bool get isEmailVerified => true;

  @override
  Future<void> signOut() async {}
}
