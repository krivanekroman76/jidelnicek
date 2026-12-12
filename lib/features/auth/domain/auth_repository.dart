import 'package:flutter/foundation.dart';

/// Minimal authenticated user descriptor (for future Firebase integration).
@immutable
class AuthUser {
  const AuthUser({
    required this.uid,
    this.email,
    this.displayName,
  });

  final String uid;
  final String? email;
  final String? displayName;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuthUser &&
        other.uid == uid &&
        other.email == email &&
        other.displayName == displayName;
  }

  @override
  int get hashCode => Object.hash(uid, email, displayName);
}

/// Authentication repository contract.
///
/// Implementation will be added when Firebase Auth is integrated.
abstract interface class AuthRepository {
  /// Emits the currently signed-in user, or `null` when signed out.
  Stream<AuthUser?> get currentUser;

  /// Triggers Google sign-in and returns the authenticated user if successful.
  Future<AuthUser?> signInWithGoogle();

  /// Signs out the current user.
  Future<void> signOut();
}
