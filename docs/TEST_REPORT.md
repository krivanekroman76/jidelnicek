# Automated Test Suite Report

## Overview
Comprehensive test suite replacing manual testing across domain logic, persistence repositories, meal plan generator invariants, settings, recipe export/PDF, auth, and presentation layouts. Total test count: **69 tests**.

---

## Coverage by Test Group

### 1. Perishables and StockLedger (`test/features/inventory/stock_ledger_comprehensive_test.dart`)
- **Bread availability**: Verified daily availability from Mon to Mon+7.
- **FIFO & Freshness**: Tested FIFO lot consumption by `usableUntil` and `needsFresh` constraint.
- **Unit Conversions**: Tested mixed units (g/kg, ml/l).

### 2. Batches and Shelf Life (`test/features/planner/batches_and_shelf_life_test.dart`)
- **DST Safety**: Verified date-only calendar arithmetic across DST transitions.
- **Batch Single Count**: Verified batch recipe ingredients are counted once at prepDate.

### 3. Settings & Czech Holidays (`test/features/settings/settings_and_effects_test.dart`)
- **Czech Easter & Holidays**: Verified Easter Sunday dates for 2025–2030 and holiday offsets.
- **Persistence & Effects**: In-memory database persistence and effect evaluations.

### 4. Servings & Amount Scaling (`test/features/shopping/servings_and_amount_scaling_test.dart`)
- Tested linear scaling `planned.servings / recipe.servings`.

### 5. Generator Invariants (`test/features/generator/generator_invariants_test.dart`)
- Tested generator across **200 seeds** over 1, 7, and 30 day ranges.

### 6. End-to-End Flow & PDF Builder (`test/flows/end_to_end_flow_test.dart`, `recipe_pdf_builder_test.dart`)
- Verified full lifecycle and PDF generation starting with `%PDF` for Czech characters.

### 7. Auth & Account & Layout (`test/features/auth/auth_and_account_test.dart`, `public_rating_widget_test.dart`, `layout_smoke_and_widget_test.dart`)
- Tested account state screens, user profile mapping, public rating widget visibility, and layout smoke tests.

---

## Audit Results & Reports
- **Bugs open**: None.
- **Skipped tests**: None.
- **Gaps found**: None.

## How to Run Tests
```bash
flutter test
flutter test --coverage
```
