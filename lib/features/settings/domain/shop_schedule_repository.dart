import 'shop_schedule.dart';

/// Contract for persisting and observing shop closure schedule settings.
abstract interface class ShopScheduleRepository {
  /// Emits the active shop schedule whenever closure settings change.
  Stream<ShopSchedule> watchSchedule();

  /// Gets the current shop schedule snapshot.
  Future<ShopSchedule> getSchedule();

  /// Updates the regular closed weekdays (1 = Monday .. 7 = Sunday).
  Future<void> setClosedWeekdays(Set<int> weekdays);

  /// Updates whether Czech public holidays preset is enabled.
  Future<void> setPublicHolidaysEnabled(bool enabled);

  /// Inserts or updates a specific closed date entry.
  Future<void> addClosedDate(ShopClosedDate closedDate);

  /// Deletes a specific closed date entry by [id].
  Future<void> removeClosedDate(String id);

  /// Overwrites specific closed dates with [closedDates].
  Future<void> setClosedDates(List<ShopClosedDate> closedDates);
}
