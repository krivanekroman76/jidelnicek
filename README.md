# Jídelníček

A modern meal planning, recipe management, and smart shopping application built with Flutter, Riverpod, and Drift SQLite. Designed primarily for Windows Desktop, Android, and Web.

---

## Implemented Features

- **Weekly Meal Planner**: 5 meal slots per day with multi-role support (Starter, Soup, Main, Dessert), meal locking, past meal status checks, servings adjustment, and per-row re-roll.
- **Recipe Management**: Create, edit, search, and view detailed recipes with ingredients, steps, timings, dish roles, prep types, and batch counts.
- **Meal Plan Generator**:
  - Configurable Day Modes (`normal`, `conservative` template pools, `experimental` untried recipes).
  - Lunch and dinner composition settings (soup + main course) with pairing penalties.
  - Repetition window settings and preview screen with reason chips, warnings, multi-select re-roll, and manual recipe picker.
- **Day Highlighting & Shop Closures**:
  - Highlights today and tomorrow with custom color tints and badges.
  - Configurable shop schedule for regular closed weekdays, specific closed dates, and Czech public holidays preset.
- **Meal Timing & Outcome Tracking**:
  - Configurable meal end times per slot with time pickers.
  - "Povedlo se" outcome checkbox on planner rows, enabled after meal end time.
  - Automatic recipe completion (`cooked = true`) and FIFO inventory/lot deduction (`StockLedger`).
- **Inventory (Sklad), Staples & Smart Shopping List**:
  - Pantry inventory tracking with counted items, perishable lots (`usableUntil`, `freshUntil`), and staple supplies (*In stock, Running low, Out*).
  - Smart shopping list that excludes staples from quantity calculations, groups running-low/out staples, handles manual shopping items, and scales ingredients by meal servings.
- **Recipe Export & Import**:
  - Export recipes into standard JSON format (formatVersion 2).
  - Import recipes with validation, duplicate detection, and resolution policies.

---

## Planned Features

- **Firebase Sign-in with Google**: Cloud authentication and synchronization across devices.
- **Family Sharing**: Real-time collaborative meal planning and shopping lists with family members.

---

## Tech Stack

- **Framework**: Flutter (Material 3)
- **State Management**: Flutter Riverpod
- **Persistence**: Drift (SQLite) with reactive streams
- **Routing**: GoRouter with responsive navigation (Side NavigationRail / Bottom NavigationBar)
- **Localization**: Czech (`cs`) via `intl`

---

## Architecture Overview

For a detailed overview of project structure, naming conventions, repository wiring, and testing patterns, please refer to [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

---

## What's New in 0.5.0

- **Staples & Manual Shopping Items**: Track pantry staples by status, suggest staples from recipes, and add manual shopping items.
- **Dish Roles & Multi-Course Composition**: Multi-role planner cells (Starter, Soup, Main, Dessert) with lunch/dinner composition settings and pairing penalties.
- **Perishable Food with Expiry Dates & FIFO StockLedger**: `StockLedger` managing inventory lots, expiry (`usableUntil`), freshness (`freshUntil`), and warnings.
- **Batch Cooking & Leftovers**: Support for recipes with `mealsPerBatch > 1`, baking days, and automatic leftover pre-assignment.

---

## Setup and Run Instructions

1. **Prerequisites**: Ensure Flutter SDK is installed and configured.
2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
3. **Generate Drift Code**:
   ```dart
   dart run build_runner build --delete-conflicting-outputs
   ```
4. **Run the App (Windows Desktop)**:
   ```bash
   flutter run -d windows
   ```
