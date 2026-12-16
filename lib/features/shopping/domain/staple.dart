import 'package:flutter/foundation.dart';
import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';

/// Status of a basic staple supply (spices, salt, oil, vinegar).
enum StapleStatus {
  inStock,
  runningLow,
  out;

  String get label => switch (this) {
        StapleStatus.inStock => AppStrings.stapleInStock,
        StapleStatus.runningLow => AppStrings.stapleRunningLow,
        StapleStatus.out => AppStrings.stapleOut,
      };

  String toJson() => name;

  static StapleStatus fromJson(String? value) {
    return StapleStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => StapleStatus.inStock,
    );
  }
}

/// Domain model for an uncounted basic staple supply item.
@immutable
class Staple {
  Staple({
    required this.id,
    required this.normalizedName,
    required this.displayName,
    this.status = StapleStatus.inStock,
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? AppDateUtils.dateOnly(DateTime.now());

  final String id;
  final String normalizedName;
  final String displayName;
  final StapleStatus status;
  final DateTime updatedAt;

  Staple copyWith({
    String? id,
    String? normalizedName,
    String? displayName,
    StapleStatus? status,
    DateTime? updatedAt,
  }) {
    return Staple(
      id: id ?? this.id,
      normalizedName: normalizedName ?? this.normalizedName,
      displayName: displayName ?? this.displayName,
      status: status ?? this.status,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'normalizedName': normalizedName,
      'displayName': displayName,
      'status': status.toJson(),
      'updatedAt': AppDateUtils.toStorageDate(updatedAt),
    };
  }

  factory Staple.fromJson(Map<String, dynamic> json) {
    return Staple(
      id: json['id'] as String? ?? '',
      normalizedName: json['normalizedName'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      status: StapleStatus.fromJson(json['status'] as String?),
      updatedAt: json['updatedAt'] != null
          ? AppDateUtils.fromStorageDate(json['updatedAt'] as String)
          : DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Staple &&
        other.id == id &&
        other.normalizedName == normalizedName &&
        other.displayName == displayName &&
        other.status == status &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hash(id, normalizedName, displayName, status, updatedAt);
}
