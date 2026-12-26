import 'auth_repository.dart';

/// Pure function building user profile payload for Firestore, enforcing field limits without storing email.
Map<String, dynamic> buildUserProfileMap(
  AuthUser user, {
  required bool isNewUser,
  DateTime? timestamp,
  String? familyId,
  bool clearFamilyId = false,
}) {
  final displayName = user.displayName?.trim();
  final trimmedName = displayName != null && displayName.isNotEmpty
      ? (displayName.length > 100 ? displayName.substring(0, 100) : displayName)
      : null;

  final photoUrl = user.photoUrl?.trim();
  final trimmedPhoto = photoUrl != null && photoUrl.isNotEmpty
      ? (photoUrl.length > 500 ? photoUrl.substring(0, 500) : photoUrl)
      : null;

  final map = <String, dynamic>{
    'displayName': trimmedName,
    'photoUrl': trimmedPhoto,
    'lastLoginAt': timestamp ?? DateTime.now(),
  };

  if (familyId != null) {
    map['familyId'] = familyId;
  } else if (clearFamilyId) {
    map['familyId'] = null;
  }

  if (isNewUser) {
    map['createdAt'] = timestamp ?? DateTime.now();
  }

  return map;
}
