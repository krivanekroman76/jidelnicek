import 'package:flutter/foundation.dart';

/// Moderation status for public community ratings.
enum ModerationStatus {
  pending,
  published,
  rejected;

  String toJson() => name;

  static ModerationStatus fromJson(String? value) {
    return ModerationStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => ModerationStatus.pending,
    );
  }
}

/// Aggregated public rating summary for a recipe.
@immutable
class PublicRatingSummary {
  const PublicRatingSummary({
    required this.recipeId,
    required this.average,
    required this.count,
  });

  final String recipeId;
  final double average;
  final int count;
}

/// A single public rating entry submitted to the community.
@immutable
class PublicRating {
  const PublicRating({
    required this.recipeId,
    required this.authorId,
    required this.stars,
    this.comment,
    this.photoUrl,
    required this.createdAt,
    this.status = ModerationStatus.published,
  });

  final String recipeId;
  final String authorId;
  final int stars;
  final String? comment;
  final String? photoUrl;
  final DateTime createdAt;
  final ModerationStatus status;
}
