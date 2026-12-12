/// Mode for automatically deducting inventory when a meal is marked as cooked.
enum InventoryDeductionMode {
  ask,
  always,
  never;

  String toJson() => name;

  static InventoryDeductionMode fromJson(String? value) {
    return InventoryDeductionMode.values.firstWhere(
      (m) => m.name == value,
      orElse: () => InventoryDeductionMode.ask,
    );
  }
}

/// Contract for persisting and observing application-wide settings.
abstract interface class SettingsRepository {
  /// Emits the active inventory deduction mode.
  Stream<InventoryDeductionMode> watchDeductionMode();

  /// Gets a snapshot of the inventory deduction mode.
  Future<InventoryDeductionMode> getDeductionMode();

  /// Updates the inventory deduction mode.
  Future<void> setDeductionMode(InventoryDeductionMode mode);
}
