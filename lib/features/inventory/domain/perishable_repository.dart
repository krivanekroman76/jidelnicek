import 'inventory_lot.dart';
import 'perishable_profile.dart';

/// Contract for persisting perishable profiles and tracking inventory lots.
abstract interface class PerishableRepository {
  /// Emits the list of perishable profiles.
  Stream<List<PerishableProfile>> watchProfiles();

  /// Gets all perishable profiles.
  Future<List<PerishableProfile>> getProfiles();

  /// Saves a perishable profile.
  Future<void> saveProfile(PerishableProfile profile);

  /// Deletes a perishable profile.
  Future<void> deleteProfile(String normalizedName);

  /// Emits all inventory lots.
  Stream<List<InventoryLot>> watchLots();

  /// Gets all inventory lots.
  Future<List<InventoryLot>> getLots();

  /// Saves an inventory lot.
  Future<void> saveLot(InventoryLot lot);

  /// Deletes an inventory lot by [id].
  Future<void> deleteLot(String id);
}
