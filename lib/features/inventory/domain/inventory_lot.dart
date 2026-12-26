import 'package:flutter/foundation.dart';

import '../../../core/utils/date_utils.dart';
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'normalizedName': normalizedName,
      'displayName': displayName,
      'amount': amount,
      'unit': unit.toJson(),
      'boughtOn': AppDateUtils.toStorageDate(boughtOn),
      'freshUntil': freshUntil != null ? AppDateUtils.toStorageDate(freshUntil!) : null,
      'usableUntil': AppDateUtils.toStorageDate(usableUntil),
      'note': note,
    };
  }

  factory InventoryLot.fromJson(Map<String, dynamic> json) {
    return InventoryLot(
      id: json['id'] as String? ?? '',
      normalizedName: json['normalizedName'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      unit: IngredientUnit.fromJson(json['unit'] as String? ?? ''),
      boughtOn: json['boughtOn'] != null
          ? AppDateUtils.fromStorageDate(json['boughtOn'] as String)
          : DateTime.now(),
      freshUntil: json['freshUntil'] != null
          ? AppDateUtils.fromStorageDate(json['freshUntil'] as String)
          : null,
      usableUntil: json['usableUntil'] != null
          ? AppDateUtils.fromStorageDate(json['usableUntil'] as String)
          : DateTime.now(),
      note: json['note'] as String? ?? '',
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is InventoryLot &&
        other.id == id &&
        other.normalizedName == normalizedName &&
        other.displayName == displayName &&
        other.amount == amount &&
        other.unit == unit &&
        other.boughtOn == boughtOn &&
        other.freshUntil == freshUntil &&
        other.usableUntil == usableUntil &&
        other.note == note;
  }

  @override
  int get hashCode => Object.hash(
        id,
        normalizedName,
        displayName,
        amount,
        unit,
        boughtOn,
        freshUntil,
        usableUntil,
        note,
      );
}
