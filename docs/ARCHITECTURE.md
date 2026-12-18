# Architecture Documentation

## Overview
`jidelnicek` is a Flutter application designed for Windows Desktop (primary target), Android, and Web. It uses a feature-first architecture, Riverpod for state management, Drift for SQLite persistence, and GoRouter for responsive navigation.

---

## Directory Structure & Conventions

```
lib/
├── app/                  # Application initialization, theme, router, and responsive shell layout
├── core/                 # Shared utilities, constants, database setup, and UI strings
│   ├── database/         # Drift database definition (app_database.dart) and database provider
│   ├── utils/            # Pure helpers (date_utils.dart, number_utils.dart, id_generator.dart)
│   ├── constants.dart    # Application-wide layout and domain constants
│   └── strings.dart      # Centralized Czech UI text strings (AppStrings)
└── features/             # Feature modules (planner, recipes, shopping, inventory, settings, generator)
    └── <feature>/
        ├── data/         # Drift repository implementations and Riverpod providers
        ├── domain/       # Immutable domain models and repository interface contracts
        └── presentation/ # Flutter screens and widgets
```

---

## Naming Conventions
* **Files**: `snake_case` (e.g., `drift_generator_settings_repository.dart`, `generator_preview_screen.dart`).
* **Classes**: `PascalCase` (e.g., `GeneratorSettingsRepository`, `GeneratorService`, `StockLedger`, `RecipeStats`).
* **Drift Tables**: `PascalCase` plural (e.g., `Staples`, `InventoryLots`, `Batches`, `MealRatings`) annotated with `@DataClassName('...')`.
* **Riverpod Providers**: `camelCase` ending with `Provider` (e.g., `staplesStreamProvider`, `recipeStatsProvider`, `publicRatingRepositoryProvider`).
* **UI Strings**: `camelCase` static constants or method generators in `AppStrings` (`lib/core/strings.dart`).

---

## Data & Persistence (Drift)
* Repositories define `abstract interface class` contracts in `domain/` and Drift implementations in `data/`.
* `AppDatabase` in `lib/core/database/app_database.dart` holds all Drift tables and manages `schemaVersion` (currently `8`).
* **Migrations**: Schema upgrades use `MigrationStrategy.onUpgrade` with incremental table/column creation and seeding. Existing user data and tables are never dropped.

---

## Business Logic & State Management
* Business logic resides in pure Dart functions and domain services (`generateMealPlan`, `computeShoppingNeeds`, `StockLedger`, `computeRecipeStats`, `computePairingPenalty`), tested via unit tests in `test/`.
* Current time is provided via `nowProvider` (`DateTime.now()`). Randomness is passed as an injectable `Random` instance for determinism in tests.
* Date-only values are normalized using `AppDateUtils.dateOnly(date)`.
* Locale formatting uses Czech (`cs`) via `intl`.

---

## Key Feature Modules
1. **Staples & Manual Items**: Pantry staples tracked by status (`inStock`, `runningLow`, `out`) and manual shopping items checked out to inventory or staples.
2. **Dish Roles & Composition**: Multi-role planner cells (Starter, Soup, Main, Dessert) with configurable lunch/dinner composition and pairing penalties.
3. **Perishable Lots & StockLedger**: Pure `StockLedger` managing inventory lots with FIFO consumption by `usableUntil` and freshness rules (`freshUntil`, `needsFresh`).
4. **Batch Cooking & Leftovers**: Recipes with `mealsPerBatch > 1`, baking days, and automatic leftover pre-assignment.
5. **Local & Public Ratings**: Local meal ratings (`MealRating`), pure `RecipeStats`, generator rating weighting and exclusion threshold, plus `PublicRatingRepository` interface with `NoopPublicRatingRepository`.

---

## Testing Strategy
* Tests are organized in `test/` mirroring domain and feature packages.
* In-memory database testing uses `NativeDatabase.memory()`.
* `initializeDateFormatting('cs')` is called in test setup.
