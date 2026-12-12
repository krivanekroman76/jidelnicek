import 'package:flutter/foundation.dart';

import '../../../core/constants.dart';
import '../../../core/utils/date_utils.dart';
import '../../recipes/domain/ingredient.dart';

/// Immutable domain model representing a single shopping list item.
@immutable
class ShoppingItem {
  ShoppingItem({
    required this.id,
    this.schemaVersion = AppConstants.currentModelSchemaVersion,
    required this.name,
    required this.amount,
    required this.unit,
    this.checked = false,
    DateTime? sourceDate,
  }) : sourceDate = sourceDate != null ? AppDateUtils.dateOnly(sourceDate) : null;

  final String id;
  final int schemaVersion;
  final String name;
  final double amount;
  final IngredientUnit unit;
  final bool checked;
  final DateTime? sourceDate;

  ShoppingItem copyWith({
    String? id,
    int? schemaVersion,
    String? name,
    double? amount,
    IngredientUnit? unit,
    bool? checked,
    DateTime? sourceDate,
    bool clearSourceDate = false,
  }) {
    return ShoppingItem(
      id: id ?? this.id,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      checked: checked ?? this.checked,
      sourceDate: clearSourceDate ? null : (sourceDate ?? this.sourceDate),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'schemaVersion': schemaVersion,
      'name': name,
      'amount': amount,
      'unit': unit.toJson(),
      'checked': checked,
      'sourceDate':
          sourceDate != null ? AppDateUtils.toStorageDate(sourceDate!) : null,
    };
  }

  factory ShoppingItem.fromJson(Map<String, dynamic> json) {
    return ShoppingItem(
      id: json['id'] as String? ?? '',
      schemaVersion: (json['schemaVersion'] as num?)?.toInt() ??
          AppConstants.currentModelSchemaVersion,
      name: json['name'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0,
      unit: IngredientUnit.fromJson(json['unit'] as String? ?? ''),
      checked: json['checked'] as bool? ?? false,
      sourceDate: json['sourceDate'] != null
          ? AppDateUtils.fromStorageDate(json['sourceDate'] as String)
          : null,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShoppingItem &&
        other.id == id &&
        other.schemaVersion == schemaVersion &&
        other.name == name &&
        other.amount == amount &&
        other.unit == unit &&
        other.checked == checked &&
        other.sourceDate == sourceDate;
  }

  @override
  int get hashCode => Object.hash(
        id,
        schemaVersion,
        name,
        amount,
        unit,
        checked,
        sourceDate,
      );
}
