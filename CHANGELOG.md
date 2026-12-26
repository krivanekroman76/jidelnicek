# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to Semantic Versioning.

## [0.10.0] - 2026-03-20

### Added
- **Windows Google Sign-In (Loopback OAuth & PKCE)**: Implemented secure installed-app loopback OAuth 2.0 flow with PKCE on Windows, macOS, and Linux using `url_launcher`, `http`, and `crypto`.
- **Email/Password Completion & Error Mapping**: Added email verification, password reset (`sendPasswordResetEmail`), unverified account resend notice, and robust table-driven Czech `FirebaseErrorMapper`.
- **Family Recipe Data Safety**: Optional `sharedFamilyId` column for recipes ensuring personal recipes never sync silently, explicit sharing actions, and removal/retention prompts on leaving families.
- **Rules Tests & Test Automation**: 88 unit and widget tests verified via `tool/count_tests.ps1`.

## [0.9.1] - 2026-03-20

### Added
- **Non-Blocking Startup & Startup Trace**: Awaits only local DB and bindings at startup; background Firebase initialization and `StartupTrace` monitoring time-to-first-frame, Firebase readiness, auth events, and family sync snapshots.
- **Error Mapping & Timeouts**: Table-driven Czech error mapping for Firebase exceptions with hints, and 10s network timeouts.
- **Firestore Persistence & Sync Status**: Offline persistence configuration and real-time sync status indicator ("Online", "Offline", "Čeká na odeslání").
- **Recipe Cloud Sync Security & Tests**: Validated security rules for `families/{fid}/recipes/{rid}` and comprehensive unit tests (82 tests total).

## [0.9.0] - 2026-03-20

### Added
- **Family Sharing & Invite Codes**: Family groups, member management, and 10-character secure invite codes (`InviteCodeUtils`) secured by Firestore security rules.
- **Email & Password Authentication**: Added email/password login and registration alongside Google Sign-In in the Account screen.
- **Rules Tests & CI**: Firestore security rules unit tests (`firebase/rules-tests`) and automated CI workflow.

## [0.8.0] - 2026-03-20

### Added
- **Firebase Authentication & Firestore**: Google Sign-In across Web, Android, iOS, and Windows Desktop (via loopback OAuth), account management screen (`/settings/account`), minimal Firestore user profiles (`users/{uid}`), and emulator support (`USE_FIREBASE_EMULATOR=true`). Local-first fallback ensures full functionality when offline or unconfigured.

## [0.7.0] - 2026-03-20

### Added
- **Recipe Export Redesign & PDF Export**: Detail screen popup menu for JSON and PDF export, multi-select export screen (`/recipes/export`), and `RecipePdfBuilder` using bundled Roboto TTF fonts for Czech character support.
- **Calendar Arithmetic Audit**: Replaced local DateTime `Duration(days:)` and `.inDays` calculations with safe `AppDateUtils.addDays` and `AppDateUtils.daysBetween`.
- **GitHub Actions CI**: Automated build, analysis, and test workflow.

## [0.6.0] - 2026-03-20

### Added
- **Local Meal Ratings & Recipe Stats**: Star ratings and notes after a meal, pure `RecipeStats` (times cooked, rating count, average stars), recipe detail history, and list filter/sorting by rating.
- **Generator Rating Guidance**: Personal rating weights in scoring function and minimum rating threshold settings.
- **Public Ratings Interface**: Prepared domain types and `PublicRatingRepository` with `NoopPublicRatingRepository` for future community sharing.

## [0.5.0] - 2026-03-20

### Added
- **Staples & Manual Shopping Items**: Track pantry staples (salt, oil, spices) by status (*In stock, Running low, Out*), suggest staples from recipes, and add manual shopping items.
- **Dish Roles & Multi-Course Composition**: Multi-role planner cells (Starter, Soup, Main, Dessert) with lunch/dinner composition settings and pairing penalties.
- **Perishable Food with Expiry Dates & FIFO StockLedger**: `StockLedger` managing inventory lots, expiry (`usableUntil`), freshness (`freshUntil`), and warnings.
- **Batch Cooking & Leftovers**: Support for recipes with `mealsPerBatch > 1`, baking days, and automatic leftover pre-assignment.
- **Automated Test Suite**: Added 7 test groups covering perishables, batches, settings, servings scaling, generator invariants (200 seeds), end-to-end flows, and layout smoke tests.

## [0.4.0] - 2026-03-20

### Added
- **Intelligent Meal Plan Generator**:
  - Configurable Day Modes per weekday (`normal`, `conservative` template pools, `experimental` for untried recipes).
  - Repetition window settings to prevent recent recipe repetition.
  - Settings screen "Plán dnů" for day profiles and template editing.
- **Generation Dialog & Preview Screen**:
  - Flexible generator dialog (start date, length chips 1/7/30 days, slot filters, overwrite switch).
  - Draft preview screen with reason chips, warnings, multi-select re-roll, manual recipe picker, and single transaction application.
  - Per-row re-roll action in the planner with Undo snackbar.
- **Architecture Updates**:
  - Added generator module documentation in `docs/ARCHITECTURE.md`.

## [0.3.0] - 2026-03-20

### Added
- **Meal Timing & Past Meal Filtering**:
  - Configurable meal end times per slot with time pickers.
  - Pure function `isMealPast` determining whether a meal slot has passed on a given date.
- **Smarter Shopping List with Urgency & Stock**:
  - Color-coded urgency categories with left color bars and chips, grouped headers, and "Máš doma" stock section.
- **"Povedlo se" & Automatic Inventory Deduction**:
  - Outcome checkbox on planner rows with automatic recipe completion and inventory deduction.

## [0.2.0] - 2026-03-20

### Added
- **Day Highlighting & Shop Closures**:
  - Configurable shop schedule, Czech public holidays preset, and planner highlights.
- **Inventory (Sklad) & Smarter Shopping List**:
  - Pantry inventory tracking with quick amount adjustments and search.
- **Recipe Export & Import**:
  - JSON export/import with duplicate policies.
- **Architecture Documentation**:
  - Added `docs/ARCHITECTURE.md`.
