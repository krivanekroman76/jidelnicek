import 'package:flutter/foundation.dart';

/// Minimal authenticated user descriptor.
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

  /// Signs out the current user.
  Future<void> signOut();
}
