import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../data/settings_providers.dart';
import '../domain/settings_repository.dart';

/// Application settings screen with navigation to account, shop schedule, meal times, inventory deduction, and family page.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _showDeductionModeDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final current =
        await ref.read(settingsRepositoryProvider).getDeductionMode();
    var selected = current;

    if (!context.mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text(AppStrings.inventoryDeductionSetting),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SegmentedButton<InventoryDeductionMode>(
                segments: const [
                  ButtonSegment(
                    value: InventoryDeductionMode.ask,
                    label: Text(AppStrings.deductionModeAsk),
                  ),
                  ButtonSegment(
                    value: InventoryDeductionMode.always,
                    label: Text(AppStrings.deductionModeAlways),
                  ),
                  ButtonSegment(
                    value: InventoryDeductionMode.never,
                    label: Text(AppStrings.deductionModeNever),
                  ),
                ],
                selected: {selected},
                onSelectionChanged: (set) =>
                    setState(() => selected = set.first),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text(AppStrings.save),
            ),
          ],
        ),
      ),
    );

    if (confirmed == true) {
      await ref.read(settingsRepositoryProvider).setDeductionMode(selected);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settingsTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.account_circle_outlined),
              title: const Text(AppStrings.accountTitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings/account'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.auto_awesome_outlined),
              title: const Text(AppStrings.generatorSettingsTitle),
              subtitle: const Text(AppStrings.generatorSettingsSubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings/generator'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.store_outlined),
              title: const Text(AppStrings.shopScheduleTitle),
              subtitle: const Text(AppStrings.shopScheduleSubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings/shop-schedule'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.access_time_outlined),
              title: const Text(AppStrings.mealTimesTitle),
              subtitle: const Text(AppStrings.mealTimesSubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings/meal-times'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.kitchen_outlined),
              title: const Text(AppStrings.inventoryDeductionSetting),
              subtitle: Consumer(
                builder: (context, ref, _) {
                  final modeAsync =
                      ref.watch(inventoryDeductionModeStreamProvider);
                  final mode = modeAsync.value ?? InventoryDeductionMode.ask;
                  final label = switch (mode) {
                    InventoryDeductionMode.ask => AppStrings.deductionModeAsk,
                    InventoryDeductionMode.always =>
                      AppStrings.deductionModeAlways,
                    InventoryDeductionMode.never =>
                      AppStrings.deductionModeNever,
                  };
                  return Text(label);
                },
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showDeductionModeDialog(context, ref),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.group_outlined),
              title: const Text(AppStrings.familyEntryTitle),
              subtitle: const Text(AppStrings.familyEntrySubtitle),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings/family'),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.download_outlined),
              title: const Text('Stažení a instalace'),
              subtitle: const Text('Windows aplikace a PWA návod pro mobil'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/settings/download'),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              AppStrings.settingsSubtitle,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
