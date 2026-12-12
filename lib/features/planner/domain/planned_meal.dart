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
  }) : date = AppDateUtils.dateOnly(date);

  final String id;
  final int schemaVersion;
  final DateTime date;
  final MealSlot slot;
  final String? recipeId;
  final String? customTitle;
  final bool locked;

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
  }) {
    return PlannedMeal(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      date: date ?? this.date,
      slot: slot ?? this.slot,
      recipeId: clearRecipeId ? null : (recipeId ?? this.recipeId),
      customTitle: clearCustomTitle ? null : (customTitle ?? this.customTitle),
      locked: locked ?? this.locked,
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
        other.locked == locked;
  }

  @override
  int get hashCode =>
      Object.hash(id, schemaVersion, date, slot, recipeId, customTitle, locked);
}
