/// Application-wide constants for layout, persistence, and domain defaults.
abstract final class AppConstants {
  /// Breakpoint width in logical pixels where navigation switches from
  /// a bottom [NavigationBar] to a side [NavigationRail].
  static const double desktopBreakpoint = 800.0;

  /// Current schema version for serialized domain models.
  static const int currentModelSchemaVersion = 1;

  /// SQLite database file name used by Drift.
  static const String databaseName = 'jidelnicek';

  /// Default number of servings for a newly created recipe.
  static const int defaultServings = 4;

  /// Default date range window in days for the monthly shopping list view.
  static const int shoppingMonthDays = 30;
}
