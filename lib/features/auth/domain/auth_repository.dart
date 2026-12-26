import 'package:flutter/foundation.dart';

/// Minimal authenticated user descriptor (excludes email).
@immutable
class AuthUser {
  const AuthUser({
    required this.uid,
    this.displayName,
    this.photoUrl,
  });

  final String uid;
  final String? displayName;
  final String? photoUrl;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthUser &&
        other.uid == uid &&
        other.displayName == displayName &&
        other.photoUrl == photoUrl;
  }

  @override
  int get hashCode => Object.hash(uid, displayName, photoUrl);
}

/// Authentication repository contract.
abstract interface class AuthRepository {
  /// Emits the currently signed-in user, or `null` when signed out.
  Stream<AuthUser?> watchAuthState();

  /// Returns the current signed-in user or null.
  AuthUser? get currentUser;

  /// Triggers Google sign-in and returns the authenticated user if successful.
  Future<AuthUser?> signInWithGoogle();

  /// Triggers sign-in with email and password.
  Future<AuthUser?> signInWithEmailAndPassword(String email, String password);

  /// Triggers registration with email and password.
  Future<AuthUser?> registerWithEmailAndPassword(String email, String password);

  /// Sends a password reset e-mail.
  Future<void> sendPasswordResetEmail(String email);

  /// Sends an e-mail verification link to the current user.
  Future<void> sendEmailVerification();

  /// Returns whether the current user's e-mail is verified.
  bool get isEmailVerified;

  /// Signs out the current user.
  Future<void> signOut();
}
