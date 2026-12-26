import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../planner/domain/meal_slot.dart';
import '../../recipes/domain/dish_role.dart';
import '../data/generator_settings_providers.dart';
import '../domain/generator_settings.dart';

/// Configuration result from the generation dialog, carrying adjusted per-run settings.
class GenerationDialogResult {
  const GenerationDialogResult({
    required this.startDate,
    required this.dayCount,
    required this.slotsToGenerate,
    required this.overwriteUnlocked,
    required this.settings,
  });

  final DateTime startDate;
  final int dayCount;
  final Set<MealSlot> slotsToGenerate;
  final bool overwriteUnlocked;
  final GeneratorSettings settings;
}

/// Dialog for setting up meal plan generation parameters with interactive day profile & composition overrides.
class GeneratorDialog extends ConsumerStatefulWidget {
  const GeneratorDialog({super.key});

  @override
  ConsumerState<GeneratorDialog> createState() => _GeneratorDialogState();
}

class _GeneratorDialogState extends ConsumerState<GeneratorDialog> {
  late DateTime _startDate;
  int _dayCount = 7;
  final Set<MealSlot> _selectedSlots = Set.from(MealSlot.values);
  bool _overwriteUnlocked = false;

  GeneratorSettings? _customSettings;

  @override
  void initState() {
    super.initState();
    _startDate = AppDateUtils.dateOnly(DateTime.now()).add(const Duration(days: 1));
  }

  void _initSettingsIfNeeded(GeneratorSettings baseSettings) {
    if (_customSettings == null) {
      final profiles = <int, DayProfile>{};
      for (var i = 1; i <= 7; i++) {
        profiles[i] = baseSettings.getProfileForWeekday(i);
      }
      _customSettings = baseSettings.copyWith(dayProfiles: profiles);
    }
  }

  void _updateProfile(int weekday, DayProfile Function(DayProfile p) updater) {
    if (_customSettings == null) return;
    final current = _customSettings!.getProfileForWeekday(weekday);
    final updated = updater(current);

    final profiles = Map<int, DayProfile>.from(_customSettings!.dayProfiles);
    profiles[weekday] = updated;

    setState(() {
      _customSettings = _customSettings!.copyWith(dayProfiles: profiles);
    });
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(generatorSettingsStreamProvider);
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text(AppStrings.generateDialogTitle),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(AppStrings.startDateLabel, style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              OutlinedButton.icon(
                icon: const Icon(Icons.calendar_today, size: 16),
                label: Text(AppDateUtils.formatDayHeader(_startDate)),
                onPressed: () async {
                  final firstDate = DateTime.now().subtract(const Duration(days: 365));
                  final lastDate = DateTime.now().add(const Duration(days: 365 * 2));
                  final initialDate = _startDate.isBefore(firstDate)
                      ? firstDate
                      : (_startDate.isAfter(lastDate) ? lastDate : _startDate);

                  final picked = await showDatePicker(
                    context: context,
                    initialDate: initialDate,
                    firstDate: firstDate,
                    lastDate: lastDate,
                    locale: const Locale('cs'),
                  );
                  if (picked != null) {
                    setState(() => _startDate = AppDateUtils.dateOnly(picked));
                  }
                },
              ),
              const SizedBox(height: 16),
              Text('Délka generování:', style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 1, label: Text(AppStrings.length1Day)),
                  ButtonSegment(value: 7, label: Text(AppStrings.length7Days)),
                  ButtonSegment(value: 30, label: Text(AppStrings.length30Days)),
                ],
                selected: {_dayCount},
                onSelectionChanged: (set) => setState(() => _dayCount = set.first),
              ),
              const SizedBox(height: 16),
              Text('Zahrnout chody:', style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (final slot in MealSlot.values)
                    FilterChip(
                      label: Text(slot.label),
                      selected: _selectedSlots.contains(slot),
                      onSelected: (selected) {
                        setState(() {
                          if (selected) {
                            _selectedSlots.add(slot);
                          } else {
                            _selectedSlots.remove(slot);
                          }
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text(AppStrings.overwriteUnlockedLabel),
                value: _overwriteUnlocked,
                onChanged: (val) => setState(() => _overwriteUnlocked = val),
              ),
              const SizedBox(height: 16),
              Text('Nastavení dnů v týdnu pro toto generování:', style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              settingsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Chyba načítání nastavení'),
                data: (baseSettings) {
                  _initSettingsIfNeeded(baseSettings);
                  final activeSettings = _customSettings!;

                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: theme.colorScheme.outlineVariant),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 7,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final weekday = index + 1;
                        final profile = activeSettings.getProfileForWeekday(weekday);

                        return ExpansionTile(
                          dense: true,
                          title: Row(
                            children: [
                              Text(
                                AppStrings.weekdayNames[index],
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const Spacer(),
                              DropdownButton<DayMode>(
                                value: profile.mode,
                                isDense: true,
                                items: const [
                                  DropdownMenuItem(
                                    value: DayMode.normal,
                                    child: Text(AppStrings.modeNormal),
                                  ),
                                  DropdownMenuItem(
                                    value: DayMode.conservative,
                                    child: Text(AppStrings.modeConservative),
                                  ),
                                  DropdownMenuItem(
                                    value: DayMode.experimental,
                                    child: Text(AppStrings.modeExperimental),
                                  ),
                                ],
                                onChanged: (mode) {
                                  if (mode != null) {
                                    _updateProfile(
                                      weekday,
                                      (p) => p.copyWith(mode: mode),
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Složení oběda:',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Wrap(
                                    spacing: 6,
                                    children: [
                                      for (final role in DishRole.values)
                                        FilterChip(
                                          label: Text(role.label),
                                          selected: profile.lunchRoles.contains(role),
                                          onSelected: (selected) {
                                            var updated = Set<DishRole>.from(profile.lunchRoles);
                                            if (selected) {
                                              updated.add(role);
                                            } else {
                                              updated.remove(role);
                                            }
                                            if (!updated.contains(DishRole.main) &&
                                                !updated.contains(DishRole.soup)) {
                                              updated.add(DishRole.main);
                                            }
                                            _updateProfile(
                                              weekday,
                                              (p) => p.copyWith(lunchRoles: updated),
                                            );
                                          },
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Složení večeře:',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Wrap(
                                    spacing: 6,
                                    children: [
                                      for (final role in DishRole.values)
                                        FilterChip(
                                          label: Text(role.label),
                                          selected: profile.dinnerRoles.contains(role),
                                          onSelected: (selected) {
                                            var updated = Set<DishRole>.from(profile.dinnerRoles);
                                            if (selected) {
                                              updated.add(role);
                                            } else {
                                              updated.remove(role);
                                            }
                                            if (!updated.contains(DishRole.main) &&
                                                !updated.contains(DishRole.soup)) {
                                              updated.add(DishRole.main);
                                            }
                                            _updateProfile(
                                              weekday,
                                              (p) => p.copyWith(dinnerRoles: updated),
                                            );
                                          },
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: _selectedSlots.isEmpty || _customSettings == null
              ? null
              : () => Navigator.of(context).pop(
                    GenerationDialogResult(
                      startDate: _startDate,
                      dayCount: _dayCount,
                      slotsToGenerate: _selectedSlots,
                      overwriteUnlocked: _overwriteUnlocked,
                      settings: _customSettings!,
                    ),
                  ),
          child: const Text(AppStrings.generateMealPlanButton),
        ),
      ],
    );
  }
}
