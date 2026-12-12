import '../../../core/strings.dart';

/// Represents a daily meal slot in the meal planner.
enum MealSlot {
  breakfast,
  morningSnack,
  lunch,
  afternoonSnack,
  dinner;

  /// Localized Czech label for this meal slot.
  String get label => switch (this) {
        MealSlot.breakfast => AppStrings.mealBreakfast,
        MealSlot.morningSnack => AppStrings.mealMorningSnack,
        MealSlot.lunch => AppStrings.mealLunch,
        MealSlot.afternoonSnack => AppStrings.mealAfternoonSnack,
        MealSlot.dinner => AppStrings.mealDinner,
      };

  /// Serializes this enum to a stable string identifier.
  String toJson() => name;

  /// Parses a [MealSlot] from its serialized string representation.
  static MealSlot fromJson(String value) {
    return MealSlot.values.firstWhere(
      (slot) => slot.name == value,
      orElse: () => MealSlot.lunch,
    );
  }
}
