import 'package:flutter/foundation.dart';

import '../../../core/utils/date_utils.dart';
import '../../recipes/domain/ingredient.dart';

/// Representation of a stored pantry/fridge item in the inventory.
@immutable
class InventoryItem {
  InventoryItem({
    required this.id,
    required this.name,
    required this.amount,
    required this.unit,
    this.note = '',
    DateTime? updatedAt,
  }) : updatedAt = updatedAt ?? AppDateUtils.dateOnly(DateTime.now());

  final String id;
  final String name;
  final double amount;
  final IngredientUnit unit;
  final String note;
  final DateTime updatedAt;

  InventoryItem copyWith({
    String? id,
    String? name,
    double? amount,
    IngredientUnit? unit,
    String? note,
    DateTime? updatedAt,
  }) {
    return InventoryItem(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      note: note ?? this.note,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InventoryItem &&
        other.id == id &&
        other.name == name &&
        other.amount == amount &&
        other.unit == unit &&
        other.note == note &&
        other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hash(id, name, amount, unit, note, updatedAt);
}
