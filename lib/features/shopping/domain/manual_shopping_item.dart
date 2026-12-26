import 'package:flutter/foundation.dart';

import '../../../core/utils/date_utils.dart';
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'unit': unit?.toJson(),
      'note': note,
      'createdAt': AppDateUtils.toStorageDate(createdAt),
      'checked': checked,
    };
  }

  factory ManualShoppingItem.fromJson(Map<String, dynamic> json) {
    return ManualShoppingItem(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble(),
      unit: json['unit'] != null ? IngredientUnit.fromJson(json['unit'] as String) : null,
      note: json['note'] as String? ?? '',
      createdAt: json['createdAt'] != null
          ? AppDateUtils.fromStorageDate(json['createdAt'] as String)
          : DateTime.now(),
      checked: json['checked'] as bool? ?? false,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ManualShoppingItem &&
        other.id == id &&
        other.name == name &&
        other.amount == amount &&
        other.unit == unit &&
        other.note == note &&
        other.createdAt == createdAt &&
        other.checked == checked;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        amount,
        unit,
        note,
        createdAt,
        checked,
      );
}
