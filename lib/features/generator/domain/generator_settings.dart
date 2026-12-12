import 'package:flutter/foundation.dart';
import '../../planner/domain/meal_slot.dart';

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
  });

  final int weekday;
  final DayMode mode;
  final Map<MealSlot, List<String>> templatePools;

  DayProfile copyWith({
    int? weekday,
    DayMode? mode,
    Map<MealSlot, List<String>>? templatePools,
  }) {
    return DayProfile(
      weekday: weekday ?? this.weekday,
      mode: mode ?? this.mode,
      templatePools: templatePools ?? this.templatePools,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DayProfile &&
        other.weekday == weekday &&
        other.mode == mode &&
        mapEquals(other.templatePools, templatePools);
  }

  @override
  int get hashCode => Object.hash(
        weekday,
        mode,
        Object.hashAll(templatePools.entries),
      );
}

/// Global configuration for the meal plan generator.
@immutable
class GeneratorSettings {
  const GeneratorSettings({
    this.repetitionWindowDays = 14,
    this.dayProfiles = const {},
  });

  final int repetitionWindowDays;
  final Map<int, DayProfile> dayProfiles;

  DayProfile getProfileForWeekday(int weekday) {
    return dayProfiles[weekday] ?? DayProfile(weekday: weekday);
  }

  GeneratorSettings copyWith({
    int? repetitionWindowDays,
    Map<int, DayProfile>? dayProfiles,
  }) {
    return GeneratorSettings(
      repetitionWindowDays: repetitionWindowDays ?? this.repetitionWindowDays,
      dayProfiles: dayProfiles ?? this.dayProfiles,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GeneratorSettings &&
        other.repetitionWindowDays == repetitionWindowDays &&
        mapEquals(other.dayProfiles, dayProfiles);
  }

  @override
  int get hashCode => Object.hash(
        repetitionWindowDays,
        Object.hashAll(dayProfiles.entries),
      );
}
