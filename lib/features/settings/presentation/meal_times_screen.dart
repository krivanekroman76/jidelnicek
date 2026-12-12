import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../planner/domain/meal_slot.dart';
import '../data/meal_schedule_providers.dart';

/// Settings screen for configuring end times for each meal slot.
class MealTimesScreen extends ConsumerWidget {
  const MealTimesScreen({super.key});

  Future<void> _pickTime(
    BuildContext context,
    WidgetRef ref,
    MealSlot slot,
    TimeOfDay currentTime,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: currentTime,
    );

    if (picked == null || !context.mounted) return;

    await ref.read(mealScheduleRepositoryProvider).setMealTime(slot, picked);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mealTimesAsync = ref.watch(mealScheduleStreamProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.mealTimesTitle),
      ),
      body: mealTimesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('${AppStrings.errorGeneric}\n$err')),
        data: (mealTimes) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                child: Text(
                  AppStrings.mealTimesSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      for (var i = 0; i < MealSlot.values.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        () {
                          final slot = MealSlot.values[i];
                          final time = mealTimes[slot] ??
                              switch (slot) {
                                MealSlot.breakfast => const TimeOfDay(hour: 9, minute: 0),
                                MealSlot.morningSnack => const TimeOfDay(hour: 10, minute: 30),
                                MealSlot.lunch => const TimeOfDay(hour: 13, minute: 30),
                                MealSlot.afternoonSnack => const TimeOfDay(hour: 16, minute: 0),
                                MealSlot.dinner => const TimeOfDay(hour: 20, minute: 0),
                              };

                          return ListTile(
                            title: Text(slot.label),
                            subtitle: const Text(AppStrings.mealEndTimeLabel),
                            trailing: TextButton.icon(
                              onPressed: () => _pickTime(context, ref, slot, time),
                              icon: const Icon(Icons.access_time),
                              label: Text(
                                '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          );
                        }(),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
