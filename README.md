# Jídelníček

A modern meal planning, recipe management, and smart shopping application built with Flutter, Riverpod, and Drift SQLite. Designed primarily for Windows Desktop, Android, and Web.

---

## Implemented Features

- **Weekly Meal Planner**: 5 meal slots per day with custom titles or recipe selection, meal locking, and past meal status checks.
- **Recipe Management**: Create, edit, search, and view detailed recipes with ingredients, steps, timings, and servings.
- **Day Highlighting & Shop Closures**:
  - Highlights today and tomorrow with custom color tints and badges.
  - Configurable shop schedule for regular closed weekdays and specific closed dates.
  - Czech public holidays preset (including Easter-based Good Friday and Easter Monday).
- **Meal Timing & Outcome Tracking**:
  - Configurable meal end times per slot with time pickers.
  - "Povedlo se" outcome checkbox on planner rows, enabled after meal end time.
  - Automatic recipe completion (`cooked = true`) and pantry inventory deduction (Ask / Always / Never).
- **Inventory (Sklad) & Smart Shopping List**:
  - Pantry inventory tracking with quick amount adjustments and search.
  - Smart shopping list that ignores past meals, groups items by urgency with color-coded bars, and separates fully-stocked items under "Máš doma".
  - Late shopping warnings and "Nakoupeno" batch inventory transfer.
- **Recipe Export & Import**:
  - Export recipes into standard JSON format with selective export.
  - Import recipes with validation, duplicate detection, and resolution policies.

---

## Planned Features

- **AI Meal Suggestion Generator**: Intelligent meal recommendations based on available inventory and preferences.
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

## What's New in 0.3.0

- Added configurable meal end times and `isMealPast` timing checks.
- Added "Povedlo se" checkboxes on planner rows with automatic recipe completion and inventory deduction (Ask/Always/Never) protected against double-deduction.
- Enhanced shopping list with urgency classification, color-coded urgency side-bars, grouped headers, and "Máš doma" stock section.
- Past meals and past shopping ranges are automatically filtered out.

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
