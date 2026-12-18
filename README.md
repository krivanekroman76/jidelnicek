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
  - Export single recipes as JSON or PDF from detail view.
  - Multi-select batch export (`/recipes/export`) supporting JSON and PDF formats.
  - Import recipes with validation, duplicate detection, and resolution policies.
- **Firebase Authentication & Firestore**:
  - Google Sign-In across Web, Android, iOS, and Windows Desktop.
  - Account screen (`/settings/account`) and minimal user profiles (`users/{uid}`).
  - Local-first fallback when offline or unconfigured.

---

## Firebase Setup & Configuration

1. **Console Configuration**:
   - Project ID: `jidelnicek-f96c3`.
   - Enable Google Sign-In in Firebase Authentication.
   - Create Firestore database in production mode (`eur3` or `europe-west3`).
   - Register Android (with SHA-1/SHA-256 keys), Web, and Windows Desktop OAuth client ID ("Desktop app" in Google Cloud Console).
2. **Desktop Secret Configuration**:
   - Create `env/dev.json` from `env/dev.example.json` and fill in `GOOGLE_DESKTOP_CLIENT_ID` and `GOOGLE_DESKTOP_CLIENT_SECRET`.
3. **Running the App**:
   - Windows Desktop with Desktop OAuth:
     ```bash
     flutter run -d windows --dart-define-from-file=env/dev.json
     ```
   - With Local Emulators:
     ```bash
     flutter run --dart-define=USE_FIREBASE_EMULATOR=true
     ```
4. **Deploying Firestore Rules**:
   ```bash
   firebase deploy --only firestore:rules
   ```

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

## Testing

Run the automated test suite covering domain logic, persistence, generator invariants, and UI layouts:
```bash
flutter test
```
See [docs/TEST_REPORT.md](docs/TEST_REPORT.md) for details on coverage, test groups, and reporting.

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
