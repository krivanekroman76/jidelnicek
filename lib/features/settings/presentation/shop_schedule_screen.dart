import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/id_generator.dart';
import '../data/shop_schedule_providers.dart';
import '../domain/czech_holidays.dart';
import '../domain/shop_schedule.dart';

/// Screen for managing shop closures (closed weekdays, public holidays toggle, and specific closed dates).
class ShopScheduleScreen extends ConsumerWidget {
  const ShopScheduleScreen({super.key});

  Future<void> _toggleWeekday(
    WidgetRef ref,
    ShopSchedule schedule,
    int weekday,
    bool closed,
  ) async {
    final updated = Set<int>.from(schedule.closedWeekdays);
    if (closed) {
      updated.add(weekday);
    } else {
      updated.remove(weekday);
    }
    await ref.read(shopScheduleRepositoryProvider).setClosedWeekdays(updated);
  }

  Future<void> _toggleHolidaysPreset(
    WidgetRef ref,
    bool enable,
  ) async {
    await ref
        .read(shopScheduleRepositoryProvider)
        .setPublicHolidaysEnabled(enable);
  }

  Future<void> _addSpecificDate(BuildContext context, WidgetRef ref) async {
    final now = ref.read(nowProvider);
    final firstDate = DateTime(now.year - 2);
    final lastDate = DateTime(now.year + 5);
    final initialDate = now.isBefore(firstDate)
        ? firstDate
        : (now.isAfter(lastDate) ? lastDate : now);

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      locale: const Locale('cs'),
    );

    if (pickedDate == null || !context.mounted) return;

    final nameController = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.addClosedDate),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppStrings.dateLabel}: ${AppDateUtils.formatDayHeader(pickedDate)}',
            ),
            const SizedBox(height: 12),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: AppStrings.closedDateNameLabel,
                hintText: AppStrings.closedDateNameHint,
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(null),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(nameController.text),
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );

    if (name == null) return;

    final closedDate = ShopClosedDate(
      id: IdGenerator.nextId(),
      date: pickedDate,
      name: name.trim().isEmpty ? null : name.trim(),
    );

    await ref.read(shopScheduleRepositoryProvider).addClosedDate(closedDate);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheduleAsync = ref.watch(shopScheduleStreamProvider);
    final theme = Theme.of(context);
    final now = ref.watch(nowProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.shopScheduleTitle),
      ),
      body: scheduleAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('${AppStrings.errorGeneric}\n$err')),
        data: (schedule) {
          final currentYearHolidays = getCzechPublicHolidaysForYear(now.year);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                AppStrings.closedWeekdaysSection,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      for (var i = 0; i < 7; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        CheckboxListTile(
                          title: Text(AppStrings.weekdayNames[i]),
                          value: schedule.closedWeekdays.contains(i + 1),
                          onChanged: (val) => _toggleWeekday(
                            ref,
                            schedule,
                            i + 1,
                            val ?? false,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                AppStrings.presetPublicHolidays,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Card(
                child: Column(
                  children: [
                    SwitchListTile(
                      title: const Text(AppStrings.presetPublicHolidays),
                      subtitle: const Text(
                        AppStrings.presetPublicHolidaysSubtitle,
                      ),
                      value: schedule.publicHolidaysEnabled,
                      onChanged: (val) => _toggleHolidaysPreset(ref, val),
                    ),
                    if (schedule.publicHolidaysEnabled) ...[
                      const Divider(height: 1),
                      ExpansionTile(
                        title: Text(
                          'Seznam svátků pro rok ${now.year} (${currentYearHolidays.length})',
                        ),
                        children: [
                          for (final h in currentYearHolidays)
                            ListTile(
                              dense: true,
                              title: Text(AppDateUtils.formatDayHeader(h.date)),
                              subtitle: Text(h.name ?? ''),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.specificClosedDatesSection,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _addSpecificDate(context, ref),
                    icon: const Icon(Icons.add),
                    label: const Text(AppStrings.addClosedDate),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (schedule.closedDates.isEmpty)
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Zatím nejsou přidány žádné vlastní specifické zavřené dny.',
                    ),
                  ),
                )
              else
                Card(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: schedule.closedDates.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = schedule.closedDates[index];
                      return ListTile(
                        title: Text(AppDateUtils.formatDayHeader(item.date)),
                        subtitle: item.name != null ? Text(item.name!) : null,
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => ref
                              .read(shopScheduleRepositoryProvider)
                              .removeClosedDate(item.id),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
