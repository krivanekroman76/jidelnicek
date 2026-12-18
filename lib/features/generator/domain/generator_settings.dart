import 'package:flutter/foundation.dart';
import '../../planner/domain/meal_slot.dart';
import '../../recipes/domain/dish_role.dart';

/// Operating mode for generating meals on a specific weekday.
enum DayMode {
  normal,
  conservative,
  experimental;

  String toJson() => name;

  static DayMode fromJson(String? value) {
    return DayMode.values.firstWhere(
      (m) => m.name == value,
      orElse: () => DayMode.normal,
    );
  }
}

/// Profile for a single weekday (1 = Monday .. 7 = Sunday).
@immutable
class DayProfile {
  const DayProfile({
    required this.weekday,
    this.mode = DayMode.normal,
    this.templatePools = const {},
    this.lunchRoles = const {DishRole.main},
    this.dinnerRoles = const {DishRole.main},
  });

  final int weekday;
  final DayMode mode;
  final Map<MealSlot, List<String>> templatePools;
  final Set<DishRole> lunchRoles;
  final Set<DishRole> dinnerRoles;

  DayProfile copyWith({
    int? weekday,
    DayMode? mode,
    Map<MealSlot, List<String>>? templatePools,
    Set<DishRole>? lunchRoles,
    Set<DishRole>? dinnerRoles,
  }) {
    return DayProfile(
      weekday: weekday ?? this.weekday,
      mode: mode ?? this.mode,
      templatePools: templatePools ?? this.templatePools,
      lunchRoles: lunchRoles ?? this.lunchRoles,
      dinnerRoles: dinnerRoles ?? this.dinnerRoles,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DayProfile &&
        other.weekday == weekday &&
        other.mode == mode &&
        mapEquals(other.templatePools, templatePools) &&
        setEquals(other.lunchRoles, lunchRoles) &&
        setEquals(other.dinnerRoles, dinnerRoles);
  }

  @override
  int get hashCode => Object.hash(
        weekday,
        mode,
        Object.hashAll(templatePools.entries),
        Object.hashAllUnordered(lunchRoles),
        Object.hashAllUnordered(dinnerRoles),
      );
}

/// Global configuration for the meal plan generator.
@immutable
class GeneratorSettings {
  const GeneratorSettings({
    this.repetitionWindowDays = 14,
    this.dayProfiles = const {},
    this.bakingWeekdays = const {6, 7},
    this.minRatingThreshold = 0,
  });

  final int repetitionWindowDays;
  final Map<int, DayProfile> dayProfiles;
  final Set<int> bakingWeekdays;
  final int minRatingThreshold;

  DayProfile getProfileForWeekday(int weekday) {
    return dayProfiles[weekday] ?? DayProfile(weekday: weekday);
  }

  GeneratorSettings copyWith({
    int? repetitionWindowDays,
    Map<int, DayProfile>? dayProfiles,
    Set<int>? bakingWeekdays,
    int? minRatingThreshold,
  }) {
    return GeneratorSettings(
      repetitionWindowDays: repetitionWindowDays ?? this.repetitionWindowDays,
      dayProfiles: dayProfiles ?? this.dayProfiles,
      bakingWeekdays: bakingWeekdays ?? this.bakingWeekdays,
      minRatingThreshold: minRatingThreshold ?? this.minRatingThreshold,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GeneratorSettings &&
        other.repetitionWindowDays == repetitionWindowDays &&
        mapEquals(other.dayProfiles, dayProfiles) &&
        setEquals(other.bakingWeekdays, bakingWeekdays) &&
        other.minRatingThreshold == minRatingThreshold;
  }

  @override
  int get hashCode => Object.hash(
        repetitionWindowDays,
        Object.hashAll(dayProfiles.entries),
        Object.hashAllUnordered(bakingWeekdays),
        minRatingThreshold,
      );
}
