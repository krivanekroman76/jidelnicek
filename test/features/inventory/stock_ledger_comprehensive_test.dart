import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/inventory/domain/inventory_item.dart';
import 'package:jidelnicek/features/inventory/domain/inventory_lot.dart';
import 'package:jidelnicek/features/inventory/domain/stock_ledger.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';

void main() {
  final monday = DateTime(2026, 4, 6); // Mon Apr 6

  test('Bread availability and freshness from Mon to Mon+7', () {
    // Bought Monday Apr 6: fresh 3 days (until Apr 9), usable 6 days (until Apr 12)
    // Arithmetic:
    // freshUntil = Apr 6 + 3 days = Apr 9
    // usableUntil = Apr 6 + 6 days = Apr 12
    final lot = InventoryLot(
      id: 'bread_lot_1',
      normalizedName: 'chleb',
      displayName: 'Chléb',
      amount: 1,
      unit: IngredientUnit.pcs,
      boughtOn: monday,
      freshUntil: DateTime(2026, 4, 9),
      usableUntil: DateTime(2026, 4, 12),
    );

    final ledger = StockLedger(
      lots: [lot],
      plainItems: const [],
      today: monday,
    );

    // Mon Apr 6 to Sun Apr 12 (7 days): available
    for (var d = 0; d <= 6; d++) {
      final testDate = monday.add(Duration(days: d));
      final totalAvail = ledger.availableAmount('Chléb', IngredientUnit.pcs, testDate);
      expect(totalAvail, 1.0, reason: 'Day $d (${testDate.toIso8601String()}) should be available');
    }

    // Mon Apr 13 (Day 7 after purchase): expired after usableUntil (Apr 12) -> 0 available
    final expDate = monday.add(const Duration(days: 7)); // Apr 13
    final expAvail = ledger.availableAmount('Chléb', IngredientUnit.pcs, expDate);
    expect(expAvail, 0.0, reason: 'Apr 13 is past usableUntil Apr 12 and must be 0');

    // Freshness checks:
    // Apr 6-9: fresh -> available for needsFresh=true
    expect(ledger.availableAmount('Chléb', IngredientUnit.pcs, DateTime(2026, 4, 9), needsFresh: true), 1.0);
    // Apr 10: usable but not fresh -> 0 available for needsFresh=true
    expect(ledger.availableAmount('Chléb', IngredientUnit.pcs, DateTime(2026, 4, 10), needsFresh: true), 0.0);
  });

  test('FIFO across two lots with different usable dates and needsFresh constraint', () {
    // Lot 1: usable until Apr 8, fresh until Apr 7
    // Lot 2: usable until Apr 12, fresh until Apr 11
    final lot1 = InventoryLot(
      id: 'l1',
      normalizedName: 'mleko',
      displayName: 'Mléko',
      amount: 500,
      unit: IngredientUnit.ml,
      boughtOn: monday,
      freshUntil: DateTime(2026, 4, 7),
      usableUntil: DateTime(2026, 4, 8),
    );

    final lot2 = InventoryLot(
      id: 'l2',
      normalizedName: 'mleko',
      displayName: 'Mléko',
      amount: 1000,
      unit: IngredientUnit.ml,
      boughtOn: monday,
      freshUntil: DateTime(2026, 4, 11),
      usableUntil: DateTime(2026, 4, 12),
    );

    final ledger = StockLedger(
      lots: [lot1, lot2],
      plainItems: const [],
      today: monday,
    );

    // Consume 300 ml without fresh requirement on Monday -> should consume from Lot 1 (expires sooner: Apr 8 vs Apr 12)
    final consumed = ledger.consume('Mléko', 300, IngredientUnit.ml, monday);
    // Arithmetic: lot1 had 500 ml -> 500 - 300 = 200 ml remaining on lot1
    expect(consumed, 300.0);
    final remainingLot1 = ledger.lots.firstWhere((l) => l.id == 'l1');
    expect(remainingLot1.amount, 200.0);

    // Consume 300 ml with needsFresh=true on Apr 8 (Lot 1 freshUntil was Apr 7, so Lot 1 is NOT fresh on Apr 8!)
    // Must skip Lot 1 and consume from Lot 2 (fresh until Apr 11)
    final freshConsumed = ledger.consume('Mléko', 300, IngredientUnit.ml, DateTime(2026, 4, 8), needsFresh: true);
    // Arithmetic: lot2 had 1000 ml -> 1000 - 300 = 700 ml remaining on lot2
    expect(freshConsumed, 300.0);
    final remainingLot2 = ledger.lots.firstWhere((l) => l.id == 'l2');
    expect(remainingLot2.amount, 700.0);
  });

  test('Mixed units (g/kg, ml/l) and plain non-perishable inventory items', () {
    final plainItem = InventoryItem(
      id: 'inv_flour',
      name: 'Mouka',
      amount: 2.0, // 2 kg
      unit: IngredientUnit.kg,
      updatedAt: monday,
    );

    final ledger = StockLedger(
      lots: const [],
      plainItems: [plainItem],
      today: monday,
    );

    // Available in g: 2.0 kg = 2000 g
    final availG = ledger.availableAmount('Mouka', IngredientUnit.g, monday);
    expect(availG, 2000.0);

    // Consume 500 g: 2000 g - 500 g = 1500 g -> remaining plain item amount: 1.5 kg
    final consumedG = ledger.consume('Mouka', 500, IngredientUnit.g, monday);
    expect(consumedG, 500.0);
    expect(ledger.plainItems.first.amount, 1.5);
  });
}
