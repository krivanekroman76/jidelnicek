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
}
