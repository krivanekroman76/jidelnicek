import 'generator_settings.dart';
import '../../planner/domain/meal_slot.dart';

/// Contract for persisting and observing generator settings and day profiles.
abstract interface class GeneratorSettingsRepository {
  /// Emits generator settings whenever changes occur.
  Stream<GeneratorSettings> watchSettings();

  /// Gets generator settings snapshot.
  Future<GeneratorSettings> getSettings();

  /// Updates the repetition window days.
  Future<void> setRepetitionWindowDays(int days);

  /// Updates the day profile mode and template pools for a specific weekday.
  Future<void> saveDayProfile(DayProfile profile);

  /// Updates the template pool for a specific weekday and slot.
  Future<void> setTemplatePool(int weekday, MealSlot slot, List<String> recipeIds);
}
