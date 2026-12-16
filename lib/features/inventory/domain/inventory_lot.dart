import 'package:flutter/foundation.dart';

import '../../recipes/domain/ingredient.dart';

/// Domain model representing an inventory lot with purchase date, freshness, and expiry.
@immutable
class InventoryLot {
  const InventoryLot({
    required this.id,
    required this.normalizedName,
    required this.displayName,
    required this.amount,
    required this.unit,
    required this.boughtOn,
    this.freshUntil,
    required this.usableUntil,
    this.note = '',
  });

  final String id;
  final String normalizedName;
  final String displayName;
  final double amount;
  final IngredientUnit unit;
  final DateTime boughtOn;
  final DateTime? freshUntil;
  final DateTime usableUntil;
  final String note;

  InventoryLot copyWith({
    String? id,
    String? normalizedName,
    String? displayName,
    double? amount,
    IngredientUnit? unit,
    DateTime? boughtOn,
    DateTime? freshUntil,
    bool clearFreshUntil = false,
    DateTime? usableUntil,
    String? note,
  }) {
    return InventoryLot(
      id: id ?? this.id,
      normalizedName: normalizedName ?? this.normalizedName,
      displayName: displayName ?? this.displayName,
      amount: amount ?? this.amount,
      unit: unit ?? this.unit,
      boughtOn: boughtOn ?? this.boughtOn,
      freshUntil: clearFreshUntil ? null : (freshUntil ?? this.freshUntil),
      usableUntil: usableUntil ?? this.usableUntil,
      note: note ?? this.note,
    );
  }
}
