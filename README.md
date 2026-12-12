# Jídelníček

A modern meal planning, recipe management, and smart shopping application built with Flutter, Riverpod, and Drift SQLite. Designed primarily for Windows Desktop, Android, and Web.

---

## Implemented Features

- **Weekly Meal Planner**: 5 meal slots per day with custom titles or recipe selection, meal locking, past meal status checks, servings adjustment, and per-row re-roll.
- **Recipe Management**: Create, edit, search, and view detailed recipes with ingredients, steps, timings, and servings.
- **Meal Plan Generator**:
  - Configurable Day Modes (`normal`, `conservative` with template pools, `experimental` for untried recipes).
  - Repetition window settings and preview screen with reason chips, warnings, multi-select re-roll, and manual recipe picker.
- **Day Highlighting & Shop Closures**:
  - Highlights today and tomorrow with custom color tints and badges.
  - Configurable shop schedule for regular closed weekdays, specific closed dates, and Czech public holidays preset.
- **Meal Timing & Outcome Tracking**:
  - Configurable meal end times per slot with time pickers.
  - "Povedlo se" outcome checkbox on planner rows, enabled after meal end time.
  - Automatic recipe completion (`cooked = true`) and pantry inventory deduction (Ask / Always / Never).
- **Inventory (Sklad) & Smart Shopping List**:
  - Pantry inventory tracking with quick amount adjustments and search.
  - Smart shopping list that ignores past meals, groups items by urgency with color-coded bars, separates fully-stocked items under "Máš doma", and scales ingredients by meal servings.
  - Late shopping warnings and "Nakoupeno" batch inventory transfer.
- **Recipe Export & Import**:
  - Export recipes into standard JSON format with selective export.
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

## What's New in 0.4.0

- **Intelligent Meal Plan Generator**: Added day modes (`normal`, `conservative` template pools, `experimental` untried recipes), repetition windows, generator configuration dialog, draft preview screen, and per-row planner re-rolls with Undo.
- **Servings Scaling**: Added per-meal servings adjustment in the planner and automatic scaling in shopping needs calculation.

---

## Setup and Run Instructions

1. **Prerequisites**: Ensure Flutter SDK is installed and configured.
2. **Install Dependencies**:
   ```bash
   flutter pub get
   ```
3. **Generate Drift Code**:
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
4. **Run the App (Windows Desktop)**:
   ```bash
   flutter run -d windows
   ```
