import 'package:flutter/foundation.dart';

import '../../../core/constants.dart';

/// Role of a member within a shared family group.
enum FamilyRole {
  owner,
  member;

  String toJson() => name;

  static FamilyRole fromJson(String value) {
    return FamilyRole.values.firstWhere(
      (role) => role.name == value,
      orElse: () => FamilyRole.member,
    );
  }
}

/// Immutable representation of a family member (reserved for future sharing).
@immutable
class FamilyMember {
  const FamilyMember({
    required this.userId,
    required this.displayName,
    this.email,
    this.role = FamilyRole.member,
    required this.joinedAt,
  });

  final String userId;
  final String displayName;
  final String? email;
  final FamilyRole role;
  final DateTime joinedAt;

  FamilyMember copyWith({
    String? userId,
    String? displayName,
    String? email,
    bool clearEmail = false,
    FamilyRole? role,
    DateTime? joinedAt,
  }) {
    return FamilyMember(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      email: clearEmail ? null : (email ?? this.email),
      role: role ?? this.role,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'displayName': displayName,
      'email': email,
      'role': role.toJson(),
      'joinedAt': joinedAt.toIso8601String(),
    };
  }

  factory FamilyMember.fromJson(Map<String, dynamic> json) {
    return FamilyMember(
      userId: json['userId'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      email: json['email'] as String?,
      role: FamilyRole.fromJson(json['role'] as String? ?? ''),
      joinedAt: json['joinedAt'] != null
          ? DateTime.parse(json['joinedAt'] as String)
          : DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FamilyMember &&
        other.userId == userId &&
        other.displayName == displayName &&
        other.email == email &&
        other.role == role &&
        other.joinedAt == joinedAt;
  }

  @override
  int get hashCode =>
      Object.hash(userId, displayName, email, role, joinedAt);
}

/// Immutable representation of a family group (reserved for future sharing).
@immutable
class Family {
  const Family({
    required this.id,
    this.schemaVersion = AppConstants.currentModelSchemaVersion,
    required this.name,
    required this.ownerId,
    this.inviteCode,
    this.members = const [],
    required this.createdAt,
  });

  final String id;
  final int schemaVersion;
  final String name;
  final String ownerId;
  final String? inviteCode;
  final List<FamilyMember> members;
  final DateTime createdAt;

  Family copyWith({
    String? id,
    int? schemaVersion,
    String? name,
    String? ownerId,
    String? inviteCode,
    bool clearInviteCode = false,
    List<FamilyMember>? members,
    DateTime? createdAt,
  }) {
    return Family(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      name: name ?? this.name,
      ownerId: ownerId ?? this.ownerId,
      inviteCode: clearInviteCode ? null : (inviteCode ?? this.inviteCode),
      members: members ?? this.members,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'schemaVersion': schemaVersion,
      'name': name,
      'ownerId': ownerId,
      'inviteCode': inviteCode,
      'members': members.map((m) => m.toJson()).toList(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Family.fromJson(Map<String, dynamic> json) {
    final rawMembers = json['members'] as List<dynamic>? ?? const [];
    return Family(
      id: json['id'] as String? ?? '',
      schemaVersion: (json['schemaVersion'] as num?)?.toInt() ??
          AppConstants.currentModelSchemaVersion,
      name: json['name'] as String? ?? '',
      ownerId: json['ownerId'] as String? ?? '',
      inviteCode: json['inviteCode'] as String?,
      members: rawMembers
          .map((item) =>
              FamilyMember.fromJson(Map<String, dynamic>.from(item as Map)))
          .toList(),
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Family &&
        other.id == id &&
        other.schemaVersion == schemaVersion &&
        other.name == name &&
        other.ownerId == ownerId &&
        other.inviteCode == inviteCode &&
        listEquals(other.members, members) &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        schemaVersion,
        name,
        ownerId,
        inviteCode,
        Object.hashAll(members),
        createdAt,
      );
}
