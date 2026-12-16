import '../../../core/utils/unit_converter.dart';
import '../../recipes/domain/ingredient.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_lot.dart';

/// Pure ledger managing inventory stock and lots with FIFO expiry and freshness rules.
class StockLedger {
  StockLedger({
    required List<InventoryLot> lots,
    required List<InventoryItem> plainItems,
    required DateTime today,
  })  : _lots = lots.map((l) => l.copyWith()).toList(),
        _plainItems = plainItems.map((p) => p.copyWith()).toList() {
    _lots.sort((a, b) => a.usableUntil.compareTo(b.usableUntil));
  }

  final List<InventoryLot> _lots;
  final List<InventoryItem> _plainItems;

  List<InventoryLot> get lots => _lots;
  List<InventoryItem> get plainItems => _plainItems;

  /// Returns total available amount of [name] in [unit] on [date], considering expiry and [needsFresh].
  double availableAmount(
    String name,
    IngredientUnit unit,
    DateTime date, {
    bool needsFresh = false,
  }) {
    final normName = UnitConverter.normalizeName(name);
    double totalCanonical = 0.0;
    final canonicalU = _canonicalUnit(unit);

    for (var i = 0; i < _lots.length; i++) {
      final lot = _lots[i];
      if (UnitConverter.normalizeName(lot.displayName) != normName) continue;
      if (!UnitConverter.areUnitsCompatible(lot.unit, unit)) continue;
      if (lot.usableUntil.isBefore(date)) continue;
      if (lot.amount <= 0) continue;

      if (needsFresh) {
        final freshLimit = lot.freshUntil ?? lot.usableUntil;
        if (freshLimit.isBefore(date)) continue;
      }

      try {
        final converted = UnitConverter.convertUnitAmount(
          lot.amount,
          lot.unit,
          canonicalU,
        );
        totalCanonical += converted;
      } catch (_) {}
    }

    for (var i = 0; i < _plainItems.length; i++) {
      final plain = _plainItems[i];
      if (UnitConverter.normalizeName(plain.name) != normName) continue;
      if (!UnitConverter.areUnitsCompatible(plain.unit, unit)) continue;
      if (plain.amount <= 0) continue;

      try {
        final converted = UnitConverter.convertUnitAmount(
          plain.amount,
          plain.unit,
          canonicalU,
        );
        totalCanonical += converted;
      } catch (_) {}
    }

    try {
      return UnitConverter.convertUnitAmount(
        totalCanonical,
        canonicalU,
        unit,
      );
    } catch (_) {
      return 0.0;
    }
  }

  /// Consumes [amount] of [name] in [unit] on [date] with FIFO, returning amount successfully satisfied.
  double consume(
    String name,
    double amount,
    IngredientUnit unit,
    DateTime date, {
    bool needsFresh = false,
  }) {
    final normName = UnitConverter.normalizeName(name);
    final canonicalU = _canonicalUnit(unit);
    var remainingCanonical = 0.0;
    try {
      remainingCanonical = UnitConverter.convertUnitAmount(amount, unit, canonicalU);
    } catch (_) {
      return 0.0;
    }

    final originalNeeded = remainingCanonical;

    // 1. Consume from lots (FIFO by usableUntil)
    for (var i = 0; i < _lots.length; i++) {
      if (remainingCanonical <= 0) break;
      final lot = _lots[i];
      if (UnitConverter.normalizeName(lot.displayName) != normName) continue;
      if (!UnitConverter.areUnitsCompatible(lot.unit, unit)) continue;
      if (lot.usableUntil.isBefore(date)) continue;
      if (lot.amount <= 0) continue;

      if (needsFresh) {
        final freshLimit = lot.freshUntil ?? lot.usableUntil;
        if (freshLimit.isBefore(date)) continue;
      }

      try {
        final lotAmountCanonical = UnitConverter.convertUnitAmount(
          lot.amount,
          lot.unit,
          canonicalU,
        );

        if (lotAmountCanonical >= remainingCanonical) {
          final consumedInLotUnit = UnitConverter.convertUnitAmount(
            remainingCanonical,
            canonicalU,
            lot.unit,
          );
          _lots[i] = lot.copyWith(
            amount: (lot.amount - consumedInLotUnit).clamp(0.0, double.infinity),
          );
          remainingCanonical = 0;
          break;
        } else {
          remainingCanonical -= lotAmountCanonical;
          _lots[i] = lot.copyWith(amount: 0.0);
        }
      } catch (_) {}
    }

    // 2. Consume from plain items if anything remains
    if (remainingCanonical > 0) {
      for (var i = 0; i < _plainItems.length; i++) {
        if (remainingCanonical <= 0) break;
        final plain = _plainItems[i];
        if (UnitConverter.normalizeName(plain.name) != normName) continue;
        if (!UnitConverter.areUnitsCompatible(plain.unit, unit)) continue;
        if (plain.amount <= 0) continue;

        try {
          final plainCanonical = UnitConverter.convertUnitAmount(
            plain.amount,
            plain.unit,
            canonicalU,
          );

          if (plainCanonical >= remainingCanonical) {
            final consumedInPlainUnit = UnitConverter.convertUnitAmount(
              remainingCanonical,
              canonicalU,
              plain.unit,
            );
            _plainItems[i] = plain.copyWith(
              amount: (plain.amount - consumedInPlainUnit).clamp(0.0, double.infinity),
            );
            remainingCanonical = 0;
            break;
          } else {
            remainingCanonical -= plainCanonical;
            _plainItems[i] = plain.copyWith(amount: 0.0);
          }
        } catch (_) {}
      }
    }

    final consumedCanonical = originalNeeded - remainingCanonical;
    try {
      return UnitConverter.convertUnitAmount(consumedCanonical, canonicalU, unit);
    } catch (_) {
      return 0.0;
    }
  }

  IngredientUnit _canonicalUnit(IngredientUnit u) {
    if (u == IngredientUnit.kg) return IngredientUnit.g;
    if (u == IngredientUnit.l) return IngredientUnit.ml;
    return u;
  }
}
