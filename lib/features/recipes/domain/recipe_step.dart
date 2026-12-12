import 'package:flutter/foundation.dart';

/// A single instruction step in a recipe, optionally carrying a timer duration.
@immutable
class RecipeStep {
  const RecipeStep({
    required this.text,
    this.timerMinutes,
  });

  final String text;
  final int? timerMinutes;

  RecipeStep copyWith({
    String? text,
    int? timerMinutes,
    bool clearTimerMinutes = false,
  }) {
    return RecipeStep(
      text: text ?? this.text,
      timerMinutes:
          clearTimerMinutes ? null : (timerMinutes ?? this.timerMinutes),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'timerMinutes': timerMinutes,
    };
  }

  factory RecipeStep.fromJson(Map<String, dynamic> json) {
    return RecipeStep(
      text: json['text'] as String? ?? '',
      timerMinutes: (json['timerMinutes'] as num?)?.toInt(),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RecipeStep &&
        other.text == text &&
        other.timerMinutes == timerMinutes;
  }

  @override
  int get hashCode => Object.hash(text, timerMinutes);
}
