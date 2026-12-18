import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../domain/auth_repository.dart';
import '../domain/user_profile.dart';
import '../domain/user_profile_repository.dart';

class FirestoreUserProfileRepository implements UserProfileRepository {
  FirestoreUserProfileRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  @override
  Future<void> syncUserProfile(AuthUser user) async {
    try {
      final docRef = _firestore.collection('users').doc(user.uid);
      final snapshot = await docRef.get();
      final isNewUser = !snapshot.exists;

      final profileData = buildUserProfileMap(user, isNewUser: isNewUser);

      // Replace DateTime with FieldValue.serverTimestamp() for Firestore
      final firestorePayload = Map<String, dynamic>.from(profileData);
      firestorePayload['lastLoginAt'] = FieldValue.serverTimestamp();
      if (isNewUser) {
        firestorePayload['createdAt'] = FieldValue.serverTimestamp();
      }

      await docRef.set(firestorePayload, SetOptions(merge: true));
    } catch (e) {
      // Failures (offline) must not block or break login
      debugPrint('Firestore profile sync skipped: $e');
    }
  }
}
