import 'package:flutter/foundation.dart';

import '../../recipes/domain/ingredient.dart';

/// Domain model representing a manually added shopping item.
@immutable
class ManualShoppingItem {
  const ManualShoppingItem({
    required this.id,
    required this.name,
    this.amount,
    this.unit,
    this.note = '',
    required this.createdAt,
    this.checked = false,
  });

  final String id;
  final String name;
  final double? amount;
  final IngredientUnit? unit;
  final String note;
  final DateTime createdAt;
  final bool checked;

  ManualShoppingItem copyWith({
    String? id,
    String? name,
    double? amount,
    bool clearAmount = false,
    IngredientUnit? unit,
    bool clearUnit = false,
    String? note,
    DateTime? createdAt,
    bool? checked,
  }) {
    return ManualShoppingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: clearAmount ? null : (amount ?? this.amount),
      unit: clearUnit ? null : (unit ?? this.unit),
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
      checked: checked ?? this.checked,
    );
  }
}
