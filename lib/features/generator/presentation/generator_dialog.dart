import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../planner/domain/meal_slot.dart';
import '../data/generator_settings_providers.dart';
import '../domain/generator_settings.dart';

/// Configuration result from the generation dialog.
class GenerationDialogResult {
  const GenerationDialogResult({
    required this.startDate,
    required this.dayCount,
    required this.slotsToGenerate,
    required this.overwriteUnlocked,
  });

  final DateTime startDate;
  final int dayCount;
  final Set<MealSlot> slotsToGenerate;
  final bool overwriteUnlocked;
}

/// Dialog for setting up meal plan generation parameters.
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

  @override
  void initState() {
    super.initState();
    _startDate = AppDateUtils.dateOnly(DateTime.now()).add(const Duration(days: 1));
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(generatorSettingsStreamProvider);
    final theme = Theme.of(context);

    return AlertDialog(
      title: const Text(AppStrings.generateDialogTitle),
      content: SizedBox(
        width: 480,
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
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _startDate,
                    firstDate: DateTime.now().subtract(const Duration(days: 30)),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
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
              Text('Režimy dnů v týdnu:', style: theme.textTheme.titleSmall),
              const SizedBox(height: 6),
              settingsAsync.when(
                loading: () => const LinearProgressIndicator(),
                error: (_, _) => const Text('Chyba načítání nastavení'),
                data: (settings) => Container(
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
                      final profile = settings.getProfileForWeekday(weekday);
                      return ListTile(
                        dense: true,
                        title: Text(AppStrings.weekdayNames[index]),
                        trailing: Text(
                          switch (profile.mode) {
                            DayMode.normal => AppStrings.modeNormal,
                            DayMode.conservative => AppStrings.modeConservative,
                            DayMode.experimental => AppStrings.modeExperimental,
                          },
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      );
                    },
                  ),
                ),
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
          onPressed: _selectedSlots.isEmpty
              ? null
              : () => Navigator.of(context).pop(
                    GenerationDialogResult(
                      startDate: _startDate,
                      dayCount: _dayCount,
                      slotsToGenerate: _selectedSlots,
                      overwriteUnlocked: _overwriteUnlocked,
                    ),
                  ),
          child: const Text(AppStrings.generateMealPlanButton),
        ),
      ],
    );
  }
}
