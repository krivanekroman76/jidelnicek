import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/inventory/domain/inventory_lot.dart';
import 'package:jidelnicek/features/inventory/domain/stock_ledger.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';

void main() {
  final today = DateTime(2026, 4, 6);

  test('StockLedger FIFO consumption by usableUntil', () {
    final lots = [
      InventoryLot(
        id: 'l1',
        normalizedName: 'chleb',
        displayName: 'Chléb',
        amount: 1,
        unit: IngredientUnit.pcs,
        boughtOn: today,
        usableUntil: today.add(const Duration(days: 2)), // expires sooner
      ),
      InventoryLot(
        id: 'l2',
        normalizedName: 'chleb',
        displayName: 'Chléb',
        amount: 1,
        unit: IngredientUnit.pcs,
        boughtOn: today,
        usableUntil: today.add(const Duration(days: 5)), // expires later
      ),
    ];

    final ledger = StockLedger(lots: lots, plainItems: [], today: today);

    // Consume 1 pcs -> should consume l1 (expires sooner)
    final consumed = ledger.consume('Chléb', 1, IngredientUnit.pcs, today);
    expect(consumed, 1.0);
    expect(ledger.lots.first.id, 'l1');
    expect(ledger.lots.first.amount, 0.0);
    expect(ledger.lots.last.id, 'l2');
    expect(ledger.lots.last.amount, 1.0);
  });

  test('StockLedger ignores expired lots past usableUntil', () {
    final lots = [
      InventoryLot(
        id: 'l1',
        normalizedName: 'chleb',
        displayName: 'Chléb',
        amount: 1,
        unit: IngredientUnit.pcs,
        boughtOn: today.subtract(const Duration(days: 5)),
        usableUntil: today.subtract(const Duration(days: 1)), // expired yesterday
      ),
    ];

    final ledger = StockLedger(lots: lots, plainItems: [], today: today);

    final avail = ledger.availableAmount('Chléb', IngredientUnit.pcs, today);
    expect(avail, 0.0);
  });
}
