import 'staple.dart';

/// Contract for persisting and observing basic staple supplies.
abstract interface class StapleRepository {
  /// Emits the full list of staples sorted by name.
  Stream<List<Staple>> watchStaples();

  /// Gets all stored staples.
  Future<List<Staple>> getStaples();

  /// Saves a staple entry.
  Future<void> saveStaple(Staple staple);

  /// Updates the supply status of a staple.
  Future<void> setStapleStatus(String id, StapleStatus status);

  /// Deletes a staple entry by [id].
  Future<void> deleteStaple(String id);

  /// Adds a list of new staples in a single transaction.
  Future<void> addStaples(List<Staple> staples);
}
