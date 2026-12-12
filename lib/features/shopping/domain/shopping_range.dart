import '../../../core/strings.dart';

/// Supported aggregation time ranges on the shopping list screen.
enum ShoppingRange {
  day,
  week,
  month;

  /// Localized Czech label for this range.
  String get label => switch (this) {
        ShoppingRange.day => AppStrings.rangeDay,
        ShoppingRange.week => AppStrings.rangeWeek,
        ShoppingRange.month => AppStrings.rangeMonth,
      };
}
