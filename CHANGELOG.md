# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to Semantic Versioning.

## [0.5.0] - 2026-03-20

### Added
- **Staples & Manual Shopping Items**: Track pantry staples (salt, oil, spices) by status (*In stock, Running low, Out*), suggest staples from recipes, and add manual shopping items.
- **Dish Roles & Multi-Course Composition**: Multi-role planner cells (Starter, Soup, Main, Dessert) with lunch/dinner composition settings and pairing penalties.
- **Perishable Food with Expiry Dates & FIFO StockLedger**: `StockLedger` managing inventory lots, expiry (`usableUntil`), freshness (`freshUntil`), and warnings.
- **Batch Cooking & Leftovers**: Support for recipes with `mealsPerBatch > 1`, baking days, and automatic leftover pre-assignment.

## [0.4.0] - 2026-03-20

### Added
- **Intelligent Meal Plan Generator**:
  - Configurable Day Modes per weekday (`normal`, `conservative` with template pools, `experimental` for untried recipes).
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
  - Configurable meal end times per slot with settings screen and time pickers.
  - Pure function `isMealPast` determining whether a meal slot has passed on a given date.
- **Smarter Shopping List with Urgency & Stock**:
  - Color-coded urgency categories with left color bars and chips, grouped headers, and "Máš doma" stock section.
- **"Povedlo se" & Automatic Inventory Deduction**:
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
