import 'package:flutter/foundation.dart';

/// Immutable domain model representing a rating given to a meal/recipe.
@immutable
class MealRating {
  const MealRating({
    required this.id,
    required this.plannedMealId,
    required this.recipeId,
    this.raterId,
    required this.stars,
    this.note = '',
    required this.ratedAt,
  }) : assert(stars >= 1 && stars <= 5, 'Stars must be between 1 and 5');

  final String id;
  final String plannedMealId;
  final String recipeId;
  final String? raterId;
  final int stars;
  final String note;
  final DateTime ratedAt;

  MealRating copyWith({
    String? id,
    String? plannedMealId,
    String? recipeId,
    String? raterId,
    bool clearRaterId = false,
    int? stars,
    String? note,
    DateTime? ratedAt,
  }) {
    return MealRating(
      id: id ?? this.id,
      plannedMealId: plannedMealId ?? this.plannedMealId,
      recipeId: recipeId ?? this.recipeId,
      raterId: clearRaterId ? null : (raterId ?? this.raterId),
      stars: stars ?? this.stars,
      note: note ?? this.note,
      ratedAt: ratedAt ?? this.ratedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is MealRating &&
        other.id == id &&
        other.plannedMealId == plannedMealId &&
        other.recipeId == recipeId &&
        other.raterId == raterId &&
        other.stars == stars &&
        other.note == note &&
        other.ratedAt == ratedAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        plannedMealId,
        recipeId,
        raterId,
        stars,
        note,
        ratedAt,
      );
}
