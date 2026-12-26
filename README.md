# Jídelníček

A modern meal planning, recipe management, and smart shopping application built with Flutter, Riverpod, and Drift SQLite. Designed primarily for Windows Desktop, Android, and Web.

---

## Implemented Features

- **Weekly Meal Planner**: 5 meal slots per day with multi-role support (Starter, Soup, Main, Dessert), meal locking, past meal status checks, servings adjustment, and per-row re-roll.
- **Recipe Management**: Create, edit, search, and view detailed recipes with ingredients, steps, timings, dish roles, prep types, and batch counts.
- **Local & Public Ratings**: Personal star ratings and notes after a meal, recipe stats (times cooked, rating count, average stars), and generator rating guidance.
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
- **Firebase Authentication & Family Sharing**:
  - Google and Email/Password sign-in with e-mail verification and password reset.
  - Family groups (`/settings/family`), member lists, and secure 10-character invite codes (`XXXXX-XXXXX`).
  - Family Recipe Cloud Sync with explicit data safety (`sharedFamilyId`) ensuring personal recipes remain private unless shared.

---

## Sign-In Matrix Per Platform

| Platform | Authentication Method | Status / Requirements |
|---|---|---|
| **Android / iOS** | Google Sign-In & Email/Password | Fully supported via Google Sign-In SDK and Firebase Auth. |
| **Web** | Google Sign-In (Popup) & Email/Password | Fully supported via Firebase Auth Web popup & credentials. |
| **Windows / macOS / Linux** | Google Sign-In (Loopback OAuth + PKCE) & Email/Password | Supported via installed-app loopback flow (`url_launcher`, `http`). Requires `--dart-define=GOOGLE_DESKTOP_CLIENT_ID=...` and `--dart-define=GOOGLE_DESKTOP_CLIENT_SECRET=...`. |

---

## Firebase Setup & Configuration

1. **Console Configuration**:
   - Project ID: `jidelnicek-f96c3`.
   - Enable Google Sign-In and Email/Password in Firebase Authentication.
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

## Troubleshooting Sign-In & Firebase Errors

- **Missing Desktop OAuth Credentials**: If desktop Google sign-in throws an error about missing configuration, pass `--dart-define=GOOGLE_DESKTOP_CLIENT_ID=...` and `--dart-define=GOOGLE_DESKTOP_CLIENT_SECRET=...`.
- **`permission-denied` in Firestore**: Ensure you are signed in and have joined a valid family group (`families/{fid}/members/{uid}`).
- **`network-request-failed` or `unavailable`**: Check your internet connection or verify if Firebase Emulators are running (`USE_FIREBASE_EMULATOR=true`).
- **`invalid-credential` / `wrong-password`**: Verify login credentials or register a new account using Email/Password.

---

## Testing & Rules Tests

1. **Flutter Test Suite**:
   ```bash
   flutter test
   ```
   See [docs/TEST_REPORT.md](docs/TEST_REPORT.md) for test counts and coverage details.
2. **Firestore Security Rules Unit Tests**:
   - Prerequisites: Node.js 20+, Java 11+, Firebase CLI.
   - Run tests (PowerShell friendly):
     ```bash
     cd firebase/rules-tests
     npm test
     ```

---

## Tech Stack

- **Framework**: Flutter (Material 3)
- **State Management**: Flutter Riverpod
- **Persistence**: Drift (SQLite) & Cloud Firestore
- **Routing**: GoRouter with responsive navigation
- **Localization**: Czech (`cs`) via `intl`

---

## Architecture Overview

For a detailed overview of project structure, naming conventions, repository wiring, and testing patterns, please refer to [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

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
   flutter run -d windows --dart-define-from-file=env/dev.json
   ```
