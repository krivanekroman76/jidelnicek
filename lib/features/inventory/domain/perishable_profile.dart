import 'package:flutter/foundation.dart';

@immutable
class PerishableProfile {
  const PerishableProfile({
    required this.normalizedName,
    required this.displayName,
    required this.defaultUsableDays,
    this.defaultFreshDays,
  });

  final String normalizedName;
  final String displayName;
  final int defaultUsableDays;
  final int? defaultFreshDays;

  PerishableProfile copyWith({
    String? normalizedName,
    String? displayName,
    int? defaultUsableDays,
    int? defaultFreshDays,
    bool clearFreshDays = false,
  }) {
    return PerishableProfile(
      normalizedName: normalizedName ?? this.normalizedName,
      displayName: displayName ?? this.displayName,
      defaultUsableDays: defaultUsableDays ?? this.defaultUsableDays,
      defaultFreshDays: clearFreshDays ? null : (defaultFreshDays ?? this.defaultFreshDays),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'normalizedName': normalizedName,
      'displayName': displayName,
      'defaultUsableDays': defaultUsableDays,
      'defaultFreshDays': defaultFreshDays,
    };
  }

  factory PerishableProfile.fromJson(Map<String, dynamic> json) {
    return PerishableProfile(
      normalizedName: json['normalizedName'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      defaultUsableDays: (json['defaultUsableDays'] as num?)?.toInt() ?? 3,
      defaultFreshDays: (json['defaultFreshDays'] as num?)?.toInt(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PerishableProfile &&
        other.normalizedName == normalizedName &&
        other.displayName == displayName &&
        other.defaultUsableDays == defaultUsableDays &&
        other.defaultFreshDays == defaultFreshDays;
  }

  @override
  int get hashCode => Object.hash(
        normalizedName,
        displayName,
        defaultUsableDays,
        defaultFreshDays,
      );
}
