# Architecture Documentation

## Overview
`jidelnicek` is a Flutter application designed for Windows Desktop (primary target), Android, and Web. It uses a feature-first architecture, Riverpod for state management, Drift for SQLite persistence, GoRouter for responsive navigation, and offline-first Firebase synchronization.

---

## Directory Structure & Conventions

```
lib/
├── app/                  # Application initialization, theme, router, and responsive shell layout
├── core/                 # Shared utilities, constants, database setup, and UI strings
│   ├── database/         # Drift database definition (app_database.dart), database provider, and LocalCacheService
│   ├── firebase/         # Firebase initialization providers, emulator config, and error mapper
│   ├── utils/            # Pure helpers (date_utils.dart, number_utils.dart, id_generator.dart, startup_trace.dart)
│   ├── constants.dart    # Application-wide layout and domain constants
│   └── strings.dart      # Centralized Czech UI text strings (AppStrings)
└── features/             # Feature modules (planner, recipes, shopping, inventory, settings, generator, auth, family)
    └── <feature>/
        ├── data/         # Drift / Firebase repository implementations and Riverpod providers
        ├── domain/       # Immutable domain models and repository interface contracts
        └── presentation/ # Flutter screens and widgets
```

---

## Naming Conventions
* **Files**: `snake_case` (e.g., `drift_generator_settings_repository.dart`, `recipe_pdf_builder.dart`, `firestore_family_repository.dart`).
* **Classes**: `PascalCase` (e.g., `GeneratorSettingsRepository`, `StockLedger`, `RecipeStats`, `FirestoreFamilyRepository`).
* **Drift Tables**: `PascalCase` plural (e.g., `Staples`, `InventoryLots`, `Batches`, `MealRatings`) annotated with `@DataClassName('...')`.
* **Riverpod Providers**: `camelCase` ending with `Provider` (e.g., `staplesStreamProvider`, `authRepositoryProvider`, `familyRepositoryProvider`).
* **UI Strings**: `camelCase` static constants or method generators in `AppStrings` (`lib/core/strings.dart`).

---

## Data & Persistence (Drift, Firestore & LocalCacheService)
* Local-first architecture: SQLite via Drift powers offline-first operations.
* Non-blocking startup: `runApp` awaits only `WidgetsFlutterBinding` and formatting/logging initialization; Firebase initializes in the background behind `firebaseInitStatusProvider`.
* Local Cache (`LocalCacheService`): Caches `AuthUser`, `Family`, and `FamilyMember` state in the Drift `AppSettings` table for instant offline startup.
* Cloud persistence: Firebase Auth & Cloud Firestore power user accounts (`users/{uid}`), family groups (`families/{fid}`), members (`members/{uid}`), invite codes (`invites/{code}`), and family recipes (`families/{fid}/recipes/{rid}`).
* Repositories define `abstract interface class` contracts in `domain/` and implementations in `data/`.
* `AppDatabase` manages `schemaVersion` (`9`) with support for family recipe data safety (`sharedFamilyId`).
* **Calendar Date Convention**: **Never use `Duration(days:)` or `.inDays` for calendar days; always use `AppDateUtils.addDays` and `AppDateUtils.daysBetween`.**

---

## Business Logic & State Management
* Business logic resides in pure Dart functions and domain services (`generateMealPlan`, `computeShoppingNeeds`, `StockLedger`, `RecipePdfBuilder`, `InviteCodeUtils`), tested via unit tests in `test/`.
* Current time is provided via `nowProvider` (`DateTime.now()`). Randomness is passed as an injectable `Random` instance for determinism in tests.

---

## Key Feature Modules
1. **Staples & Manual Items**: Pantry staples tracked by status (`inStock`, `runningLow`, `out`) and manual shopping items.
2. **Dish Roles & Composition**: Multi-role planner cells (Starter, Soup, Main, Dessert) with lunch/dinner composition settings and pairing penalties.
3. **Perishable Lots & StockLedger**: Pure `StockLedger` managing inventory lots with FIFO consumption by `usableUntil` and freshness rules.
4. **Batch Cooking & Leftovers**: Recipes with `mealsPerBatch > 1`, baking days, and automatic leftover pre-assignment.
5. **Local & Public Ratings**: Local meal ratings (`MealRating`), pure `RecipeStats`, and `PublicRatingRepository` interface with `NoopPublicRatingRepository`.
6. **Recipe Export & PDF Builder**: Single and multi-select JSON export and professional recipe PDF generation (`RecipePdfBuilder`) using bundled Roboto TTF fonts.
7. **Auth & Family Sharing**: Google and Email/Password sign-in, account management, family groups, members, secure invite codes (`InviteCodeUtils`), and bidirectional recipe cloud sync secured by robust Firestore security rules.

---

## Testing Strategy
* Tests are organized in `test/` mirroring domain and feature packages.
* In-memory database testing uses `NativeDatabase.memory()`.
* Firebase is mocked using fakes (`FakeAuthRepository`, `FakeFamilyRepository`) in all tests.
