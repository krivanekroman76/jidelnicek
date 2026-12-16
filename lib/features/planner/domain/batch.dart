import 'package:flutter/foundation.dart';
import '../../../core/utils/date_utils.dart';

/// Domain model for a multi-portion prepared batch (e.g. goulash or baked cake).
@immutable
class Batch {
  Batch({
    required this.id,
    required this.recipeId,
    required DateTime prepDate,
    required DateTime lastEdibleDate,
  })  : prepDate = AppDateUtils.dateOnly(prepDate),
        lastEdibleDate = AppDateUtils.dateOnly(lastEdibleDate);

  final String id;
  final String recipeId;
  final DateTime prepDate;
  final DateTime lastEdibleDate;

  Batch copyWith({
    String? id,
    String? recipeId,
    DateTime? prepDate,
    DateTime? lastEdibleDate,
  }) {
    return Batch(
      id: id ?? this.id,
      recipeId: recipeId ?? this.recipeId,
      prepDate: prepDate ?? this.prepDate,
      lastEdibleDate: lastEdibleDate ?? this.lastEdibleDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'recipeId': recipeId,
      'prepDate': AppDateUtils.toStorageDate(prepDate),
      'lastEdibleDate': AppDateUtils.toStorageDate(lastEdibleDate),
    };
  }

  factory Batch.fromJson(Map<String, dynamic> json) {
    return Batch(
      id: json['id'] as String? ?? '',
      recipeId: json['recipeId'] as String? ?? '',
      prepDate: json['prepDate'] != null
          ? AppDateUtils.fromStorageDate(json['prepDate'] as String)
          : DateTime.now(),
      lastEdibleDate: json['lastEdibleDate'] != null
          ? AppDateUtils.fromStorageDate(json['lastEdibleDate'] as String)
          : DateTime.now(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Batch &&
        other.id == id &&
        other.recipeId == recipeId &&
        other.prepDate == prepDate &&
        other.lastEdibleDate == lastEdibleDate;
  }

  @override
  int get hashCode => Object.hash(id, recipeId, prepDate, lastEdibleDate);
}
