import 'staple.dart';

/// Contract for persisting and observing staple items.
abstract interface class StapleRepository {
  Stream<List<Staple>> watchStaples();
  Future<List<Staple>> getStaples();
  Future<void> saveStaple(Staple staple);
  Future<void> addStaples(List<Staple> staples);
  Future<void> deleteStaple(String id);
  Future<void> setStapleStatus(String id, StapleStatus status);
}
