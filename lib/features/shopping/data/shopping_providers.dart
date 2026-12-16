import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../inventory/data/inventory_lot_providers.dart';
import '../../inventory/data/inventory_providers.dart';
import '../../inventory/data/perishable_profile_providers.dart';
import '../../inventory/data/staple_providers.dart';
import '../../planner/data/planner_providers.dart';
import '../../recipes/data/recipe_providers.dart';
import '../../settings/data/meal_schedule_providers.dart';
import '../../settings/data/shop_schedule_providers.dart';
import '../../settings/domain/shop_schedule.dart';
import '../domain/compute_shopping_needs.dart';
import '../domain/shopping_item.dart';
import '../domain/shopping_range.dart';
import '../domain/shopping_repository.dart';
import 'drift_shopping_repository.dart';

/// Deterministic prefix for aggregated shopping items stored in [ShoppingItems].
const String aggregatedItemIdPrefix = 'agg:';
const String stapleItemIdPrefix = 'staple:';
const String manualItemIdPrefix = 'manual:';

/// Builds a deterministic ID for a shopping need line key.
String aggregatedItemId(String normalizedName, String unitName) =>
    '$aggregatedItemIdPrefix$normalizedName::$unitName';

String stapleShoppingId(String stapleId) => '$stapleItemIdPrefix$stapleId';
String manualShoppingId(String itemId) => '$manualItemIdPrefix$itemId';

/// Provides the active [ShoppingRepository] implementation.
final shoppingRepositoryProvider = Provider<ShoppingRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftShoppingRepository(db);
});

/// Streams all persisted shopping items (for keeping checked states).
final shoppingItemsStreamProvider = StreamProvider<List<ShoppingItem>>((ref) {
  return ref.watch(shoppingRepositoryProvider).watchItems();
});

/// Holds state for whether to deduct current inventory from shopping needs.
class DeductInventoryNotifier extends Notifier<bool> {
  @override
  bool build() => true;

  void toggle() {
    state = !state;
  }

  void set(bool value) {
    state = value;
  }
}

final deductInventoryProvider =
    NotifierProvider<DeductInventoryNotifier, bool>(
  DeductInventoryNotifier.new,
);

/// Holds the active aggregation range mode (`day`, `week`, `month`).
class ShoppingRangeNotifier extends Notifier<ShoppingRange> {
  @override
  ShoppingRange build() => ShoppingRange.week;

  void setRange(ShoppingRange range) {
    state = range;
  }
}

final shoppingRangeProvider =
    NotifierProvider<ShoppingRangeNotifier, ShoppingRange>(
  ShoppingRangeNotifier.new,
);

/// Holds the anchor date used to compute the shopping aggregation window.
class ShoppingAnchorDateNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => AppDateUtils.dateOnly(DateTime.now());

  void previous(ShoppingRange range) {
    state = switch (range) {
      ShoppingRange.day => state.subtract(const Duration(days: 1)),
      ShoppingRange.week => state.subtract(const Duration(days: 7)),
      ShoppingRange.month => DateTime(state.year, state.month - 1, 1),
    };
  }

  void next(ShoppingRange range) {
    state = switch (range) {
      ShoppingRange.day => state.add(const Duration(days: 1)),
      ShoppingRange.week => state.add(const Duration(days: 7)),
      ShoppingRange.month => DateTime(state.year, state.month + 1, 1),
    };
  }

  void goToToday() {
    state = AppDateUtils.dateOnly(DateTime.now());
  }
}

final shoppingAnchorDateProvider =
    NotifierProvider<ShoppingAnchorDateNotifier, DateTime>(
  ShoppingAnchorDateNotifier.new,
);

/// Computes the active inclusive [DateRange] for the shopping screen.
final shoppingDateRangeProvider = Provider<DateRange>((ref) {
  final range = ref.watch(shoppingRangeProvider);
  final anchor = ref.watch(shoppingAnchorDateProvider);

  return switch (range) {
    ShoppingRange.day => DateRange(anchor, anchor),
    ShoppingRange.week => () {
        final start = AppDateUtils.startOfWeek(anchor);
        return DateRange(start, start.add(const Duration(days: 6)));
      }(),
    ShoppingRange.month => DateRange(
        AppDateUtils.startOfMonth(anchor),
        AppDateUtils.endOfMonth(anchor),
      ),
  };
});

/// Computes shopping needs for the active date range, subtracting inventory
/// chronologically when [deductInventoryProvider] is enabled.
final computedShoppingNeedsProvider =
    Provider<AsyncValue<ShoppingNeedsResult>>((ref) {
  final dateRange = ref.watch(shoppingDateRangeProvider);
  final now = ref.watch(nowProvider);
  final mealsAsync = ref.watch(mealsInRangeProvider(dateRange));
  final recipesAsync = ref.watch(recipesListProvider);
  final inventoryAsync = ref.watch(inventoryListProvider);
  final lotsAsync = ref.watch(inventoryLotsStreamProvider);
  final profilesAsync = ref.watch(perishableProfilesStreamProvider);
  final staplesAsync = ref.watch(staplesStreamProvider);
  final scheduleAsync = ref.watch(shopScheduleStreamProvider);
  final mealTimesAsync = ref.watch(mealScheduleStreamProvider);
  final deductInventory = ref.watch(deductInventoryProvider);

  if (mealsAsync.isLoading ||
      recipesAsync.isLoading ||
      inventoryAsync.isLoading ||
      lotsAsync.isLoading ||
      profilesAsync.isLoading ||
      staplesAsync.isLoading ||
      scheduleAsync.isLoading ||
      mealTimesAsync.isLoading) {
    return const AsyncValue.loading();
  }

  if (mealsAsync.hasError) {
    return AsyncValue.error(mealsAsync.error!, mealsAsync.stackTrace ?? StackTrace.empty);
  }
  if (recipesAsync.hasError) {
    return AsyncValue.error(recipesAsync.error!, recipesAsync.stackTrace ?? StackTrace.empty);
  }
  if (inventoryAsync.hasError) {
    return AsyncValue.error(inventoryAsync.error!, inventoryAsync.stackTrace ?? StackTrace.empty);
  }
  if (lotsAsync.hasError) {
    return AsyncValue.error(lotsAsync.error!, lotsAsync.stackTrace ?? StackTrace.empty);
  }
  if (profilesAsync.hasError) {
    return AsyncValue.error(profilesAsync.error!, profilesAsync.stackTrace ?? StackTrace.empty);
  }
  if (staplesAsync.hasError) {
    return AsyncValue.error(staplesAsync.error!, staplesAsync.stackTrace ?? StackTrace.empty);
  }
  if (scheduleAsync.hasError) {
    return AsyncValue.error(scheduleAsync.error!, scheduleAsync.stackTrace ?? StackTrace.empty);
  }
  if (mealTimesAsync.hasError) {
    return AsyncValue.error(mealTimesAsync.error!, mealTimesAsync.stackTrace ?? StackTrace.empty);
  }

  final meals = mealsAsync.value ?? const [];
  final recipes = recipesAsync.value ?? const [];
  final inventory = inventoryAsync.value ?? const [];
  final lots = lotsAsync.value ?? const [];
  final profiles = profilesAsync.value ?? const [];
  final staples = staplesAsync.value ?? const [];
  final schedule = scheduleAsync.value ?? const ShopSchedule();
  final mealTimes = mealTimesAsync.value ?? const {};

  final result = computeShoppingNeeds(
    plannedMeals: meals,
    recipes: recipes,
    inventory: inventory,
    lots: lots,
    perishableProfiles: profiles,
    staples: staples,
    shopSchedule: schedule,
    range: dateRange,
    now: now,
    mealTimes: mealTimes,
    deductInventory: deductInventory,
  );

  return AsyncValue.data(result);
});
