import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/utils/date_utils.dart';
import '../../planner/data/planner_providers.dart';
import '../../recipes/data/recipe_providers.dart';
import '../../recipes/domain/ingredient.dart';
import '../../recipes/domain/recipe.dart';
import '../domain/shopping_item.dart';
import '../domain/shopping_range.dart';
import '../domain/shopping_repository.dart';
import 'drift_shopping_repository.dart';

/// Deterministic prefix for aggregated shopping items stored in [ShoppingItems].
const String aggregatedItemIdPrefix = 'agg:';

/// Builds a deterministic ID for an aggregated ingredient key.
String aggregatedItemId(String normalizedName, IngredientUnit unit) =>
    '$aggregatedItemIdPrefix$normalizedName::${unit.name}';

/// Provides the active [ShoppingRepository] implementation.
///
/// Swap this provider's implementation when cloud sync (Firestore) is added.
final shoppingRepositoryProvider = Provider<ShoppingRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftShoppingRepository(db);
});

/// Streams all persisted shopping items.
final shoppingItemsStreamProvider = StreamProvider<List<ShoppingItem>>((ref) {
  return ref.watch(shoppingRepositoryProvider).watchItems();
});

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

/// Aggregates ingredients of all planned meals within the active date range,
/// merging items that share the same normalized name and [IngredientUnit],
/// and preserving checked state persisted in [ShoppingRepository].
final aggregatedShoppingItemsProvider =
    Provider<AsyncValue<List<ShoppingItem>>>((ref) {
  final dateRange = ref.watch(shoppingDateRangeProvider);
  final mealsAsync = ref.watch(mealsInRangeProvider(dateRange));
  final recipesAsync = ref.watch(recipesListProvider);
  final storedItemsAsync = ref.watch(shoppingItemsStreamProvider);

  if (mealsAsync.isLoading ||
      recipesAsync.isLoading ||
      storedItemsAsync.isLoading) {
    return const AsyncValue.loading();
  }

  if (mealsAsync.hasError) {
    return AsyncValue.error(
      mealsAsync.error!,
      mealsAsync.stackTrace ?? StackTrace.empty,
    );
  }
  if (recipesAsync.hasError) {
    return AsyncValue.error(
      recipesAsync.error!,
      recipesAsync.stackTrace ?? StackTrace.empty,
    );
  }
  if (storedItemsAsync.hasError) {
    return AsyncValue.error(
      storedItemsAsync.error!,
      storedItemsAsync.stackTrace ?? StackTrace.empty,
    );
  }

  final meals = mealsAsync.value ?? const [];
  final recipes = recipesAsync.value ?? const [];
  final storedItems = storedItemsAsync.value ?? const [];

  final recipeById = <String, Recipe>{
    for (final recipe in recipes) recipe.id: recipe,
  };
  final storedCheckedById = <String, bool>{
    for (final item in storedItems) item.id: item.checked,
  };

  final merged = <String, _MergedIngredient>{};
  for (final meal in meals) {
    final recipeId = meal.recipeId;
    if (recipeId == null) continue;
    final recipe = recipeById[recipeId];
    if (recipe == null) continue;

    for (final ingredient in recipe.ingredients) {
      final displayName = ingredient.name.trim();
      if (displayName.isEmpty) continue;
      final normalizedName = displayName.toLowerCase();
      final key = aggregatedItemId(normalizedName, ingredient.unit);

      final existing = merged[key];
      if (existing == null) {
        merged[key] = _MergedIngredient(
          id: key,
          name: displayName,
          amount: ingredient.amount,
          unit: ingredient.unit,
          sourceDate: dateRange.start,
        );
      } else {
        existing.amount += ingredient.amount;
      }
    }
  }

  final result = merged.values
      .map(
        (entry) => ShoppingItem(
          id: entry.id,
          name: entry.name,
          amount: entry.amount,
          unit: entry.unit,
          checked: storedCheckedById[entry.id] ?? false,
          sourceDate: entry.sourceDate,
        ),
      )
      .toList()
    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

  return AsyncValue.data(result);
});

class _MergedIngredient {
  _MergedIngredient({
    required this.id,
    required this.name,
    required this.amount,
    required this.unit,
    required this.sourceDate,
  });

  final String id;
  final String name;
  double amount;
  final IngredientUnit unit;
  final DateTime sourceDate;
}
