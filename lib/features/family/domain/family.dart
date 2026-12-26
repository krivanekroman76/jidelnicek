import 'package:flutter/foundation.dart';

/// Role of a user in a family.
enum FamilyRole {
  owner,
  member;

  String toJson() => name;

  static FamilyRole fromJson(String? value) {
    return FamilyRole.values.firstWhere(
      (r) => r.name == value,
      orElse: () => FamilyRole.member,
    );
  }
}

/// Represents a shared family group.
@immutable
class Family {
  const Family({
    required this.id,
    required this.name,
    required this.ownerUid,
    required this.createdAt,
  });

  final String id;
  final String name;
  final String ownerUid;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Family &&
        other.id == id &&
        other.name == name &&
        other.ownerUid == ownerUid &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(id, name, ownerUid, createdAt);
}

/// Represents a member belonging to a family.
@immutable
class FamilyMember {
  const FamilyMember({
    required this.uid,
    required this.role,
    this.displayName,
    this.photoUrl,
    required this.joinedAt,
  });

  final String uid;
  final FamilyRole role;
  final String? displayName;
  final String? photoUrl;
  final DateTime joinedAt;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FamilyMember &&
        other.uid == uid &&
        other.role == role &&
        other.displayName == displayName &&
        other.photoUrl == photoUrl &&
        other.joinedAt == joinedAt;
  }

  @override
  int get hashCode => Object.hash(uid, role, displayName, photoUrl, joinedAt);
}

/// Represents an active invite code to join a family.
@immutable
class FamilyInvite {
  const FamilyInvite({
    required this.code,
    required this.familyId,
    required this.createdBy,
    required this.expiresAt,
  });

  final String code;
  final String familyId;
  final String createdBy;
  final DateTime expiresAt;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FamilyInvite &&
        other.code == code &&
        other.familyId == familyId &&
        other.createdBy == createdBy &&
        other.expiresAt == expiresAt;
  }

  @override
  int get hashCode => Object.hash(code, familyId, createdBy, expiresAt);
}
