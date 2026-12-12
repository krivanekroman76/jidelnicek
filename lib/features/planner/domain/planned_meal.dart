import 'package:flutter/foundation.dart';

import '../../../core/constants.dart';
import '../../../core/utils/date_utils.dart';
import 'meal_slot.dart';

/// Immutable domain model representing a single meal assigned to a date and slot.
@immutable
class PlannedMeal {
  PlannedMeal({
    required this.id,
    this.schemaVersion = AppConstants.currentModelSchemaVersion,
    required DateTime date,
    required this.slot,
    this.recipeId,
    this.customTitle,
    this.locked = false,
    this.servings = AppConstants.defaultServings,
    this.turnedOutWell = false,
    this.outcomeMarkedAt,
    this.ingredientsDeductedAt,
  }) : date = AppDateUtils.dateOnly(date);

  final String id;
  final int schemaVersion;
  final DateTime date;
  final MealSlot slot;
  final String? recipeId;
  final String? customTitle;
  final bool locked;
  final int servings;
  final bool turnedOutWell;
  final DateTime? outcomeMarkedAt;
  final DateTime? ingredientsDeductedAt;

  PlannedMeal copyWith({
    String? id,
    int? schemaVersion,
    DateTime? date,
    MealSlot? slot,
    String? recipeId,
    bool clearRecipeId = false,
    String? customTitle,
    bool clearCustomTitle = false,
    bool? locked,
    int? servings,
    bool? turnedOutWell,
    DateTime? outcomeMarkedAt,
    bool clearOutcomeMarkedAt = false,
    DateTime? ingredientsDeductedAt,
    bool clearIngredientsDeductedAt = false,
  }) {
    return PlannedMeal(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      date: date ?? this.date,
      slot: slot ?? this.slot,
      recipeId: clearRecipeId ? null : (recipeId ?? this.recipeId),
      customTitle: clearCustomTitle ? null : (customTitle ?? this.customTitle),
      locked: locked ?? this.locked,
      servings: servings ?? this.servings,
      turnedOutWell: turnedOutWell ?? this.turnedOutWell,
      outcomeMarkedAt: clearOutcomeMarkedAt
          ? null
          : (outcomeMarkedAt ?? this.outcomeMarkedAt),
      ingredientsDeductedAt: clearIngredientsDeductedAt
          ? null
          : (ingredientsDeductedAt ?? this.ingredientsDeductedAt),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'schemaVersion': schemaVersion,
      'date': AppDateUtils.toStorageDate(date),
      'slot': slot.toJson(),
      'recipeId': recipeId,
      'customTitle': customTitle,
      'locked': locked,
      'servings': servings,
      'turnedOutWell': turnedOutWell,
      'outcomeMarkedAt': outcomeMarkedAt?.toIso8601String(),
      'ingredientsDeductedAt': ingredientsDeductedAt?.toIso8601String(),
    };
  }

  factory PlannedMeal.fromJson(Map<String, dynamic> json) {
    return PlannedMeal(
      id: json['id'] as String? ?? '',
      schemaVersion: (json['schemaVersion'] as num?)?.toInt() ??
          AppConstants.currentModelSchemaVersion,
      date: json['date'] != null
          ? AppDateUtils.fromStorageDate(json['date'] as String)
          : AppDateUtils.dateOnly(DateTime.now()),
      slot: MealSlot.fromJson(json['slot'] as String? ?? ''),
      recipeId: json['recipeId'] as String?,
      customTitle: json['customTitle'] as String?,
      locked: json['locked'] as bool? ?? false,
      servings: (json['servings'] as num?)?.toInt() ??
          AppConstants.defaultServings,
      turnedOutWell: json['turnedOutWell'] as bool? ?? false,
      outcomeMarkedAt: json['outcomeMarkedAt'] != null
          ? DateTime.parse(json['outcomeMarkedAt'] as String)
          : null,
      ingredientsDeductedAt: json['ingredientsDeductedAt'] != null
          ? DateTime.parse(json['ingredientsDeductedAt'] as String)
          : null,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PlannedMeal &&
        other.id == id &&
        other.schemaVersion == schemaVersion &&
        other.date == date &&
        other.slot == slot &&
        other.recipeId == recipeId &&
        other.customTitle == customTitle &&
        other.locked == locked &&
        other.servings == servings &&
        other.turnedOutWell == turnedOutWell &&
        other.outcomeMarkedAt == outcomeMarkedAt &&
        other.ingredientsDeductedAt == ingredientsDeductedAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        schemaVersion,
        date,
        slot,
        recipeId,
        customTitle,
        locked,
        servings,
        turnedOutWell,
        outcomeMarkedAt,
        ingredientsDeductedAt,
      );
}
