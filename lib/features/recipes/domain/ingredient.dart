import 'package:flutter/foundation.dart';

import '../../../core/strings.dart';

/// Measurement units supported for recipe ingredients and shopping items.
enum IngredientUnit {
  g,
  kg,
  ml,
  l,
  tsp,
  tbsp,
  pcs,
  pinch,
  other;

  /// Localized Czech label for this unit.
  String get label => switch (this) {
        IngredientUnit.g => AppStrings.unitG,
        IngredientUnit.kg => AppStrings.unitKg,
        IngredientUnit.ml => AppStrings.unitMl,
        IngredientUnit.l => AppStrings.unitL,
        IngredientUnit.tsp => AppStrings.unitTsp,
        IngredientUnit.tbsp => AppStrings.unitTbsp,
        IngredientUnit.pcs => AppStrings.unitPcs,
        IngredientUnit.pinch => AppStrings.unitPinch,
        IngredientUnit.other => AppStrings.unitOther,
      };

  /// Serializes this enum to a stable string key.
  String toJson() => name;

  /// Parses an [IngredientUnit] from its serialized string representation.
  static IngredientUnit fromJson(String value) {
    return IngredientUnit.values.firstWhere(
      (unit) => unit.name == value,
      orElse: () => IngredientUnit.other,
    );
  }
}

/// An immutable ingredient entry belonging to a recipe.
@immutable
class Ingredient {
  const Ingredient({
    this.group,
    required this.name,
    required this.amount,
    required this.unit,
    this.note = '',
    this.needsFresh = false,
  });

  final String? group;
  final String name;
  final double amount;
  final IngredientUnit unit;
  final String note;
  final bool needsFresh;

  Ingredient copyWith({
    String? group,
    bool clearGroup = false,
    String? name,
    double? amount,
    IngredientUnit? unit,
    String? note,
    bool? needsFresh,
  }) {
    return Ingredient(
      group: clearGroup ? null : (group ?? this.group),
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      needsFresh: needsFresh ?? this.needsFresh,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'group': group,
      'name': name,
      'amount': amount,
      'unit': unit.toJson(),
      'note': note,
      'needsFresh': needsFresh,
    };
  }

  factory Ingredient.fromJson(Map<String, dynamic> json) {
    return Ingredient(
      group: json['group'] as String?,
      name: json['name'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      unit: IngredientUnit.fromJson(json['unit'] as String? ?? ''),
      note: json['note'] as String? ?? '',
      needsFresh: json['needsFresh'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Ingredient &&
        other.group == group &&
        other.name == name &&
        other.amount == amount &&
        other.unit == unit &&
        other.note == note &&
        other.needsFresh == needsFresh;
  }

  @override
  int get hashCode => Object.hash(group, name, amount, unit, note, needsFresh);
}
