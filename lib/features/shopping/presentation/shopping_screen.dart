import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/number_utils.dart';
import '../data/shopping_providers.dart';
import '../domain/shopping_range.dart';

/// Displays aggregated ingredients from planned meals for a day, week, or month.
class ShoppingScreen extends ConsumerWidget {
  const ShoppingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rangeMode = ref.watch(shoppingRangeProvider);
    final dateRange = ref.watch(shoppingDateRangeProvider);
    final itemsAsync = ref.watch(aggregatedShoppingItemsProvider);

    final items = itemsAsync.value ?? const [];
    final checkedCount = items.where((item) => item.checked).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.shoppingTitle),
        actions: [
          if (checkedCount > 0)
            IconButton(
              tooltip: AppStrings.clearCheckedItems,
              icon: const Icon(Icons.cleaning_services_outlined),
              onPressed: () =>
                  ref.read(shoppingRepositoryProvider).clearChecked(),
            ),
          TextButton(
            onPressed: () =>
                ref.read(shoppingAnchorDateProvider.notifier).goToToday(),
            child: const Text(AppStrings.today),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: SegmentedButton<ShoppingRange>(
              segments: [
                for (final range in ShoppingRange.values)
                  ButtonSegment(
                    value: range,
                    label: Text(range.label),
                  ),
              ],
              selected: {rangeMode},
              onSelectionChanged: (selection) {
                ref
                    .read(shoppingRangeProvider.notifier)
                    .setRange(selection.first);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  tooltip: AppStrings.previousRange,
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => ref
                      .read(shoppingAnchorDateProvider.notifier)
                      .previous(rangeMode),
                ),
                const SizedBox(width: 8),
                Text(
                  rangeMode == ShoppingRange.month
                      ? AppDateUtils.formatMonthYear(dateRange.start)
                      : AppDateUtils.formatDateRange(
                          dateRange.start,
                          dateRange.end,
                        ),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: AppStrings.nextRange,
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => ref
                      .read(shoppingAnchorDateProvider.notifier)
                      .next(rangeMode),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: itemsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('${AppStrings.errorGeneric}\n$error'),
                ),
              ),
              data: (aggregatedItems) {
                if (aggregatedItems.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.shopping_cart_outlined, size: 56),
                          SizedBox(height: 12),
                          Text(
                            AppStrings.shoppingEmptyTitle,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 6),
                          Text(
                            AppStrings.shoppingEmptySubtitle,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          AppStrings.checkedProgress(
                            checkedCount,
                            aggregatedItems.length,
                          ),
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        itemCount: aggregatedItems.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 6),
                        itemBuilder: (context, index) {
                          final item = aggregatedItems[index];
                          final amountLabel =
                              '${NumberUtils.formatAmount(item.amount)} ${item.unit.label}';
                          return Card(
                            child: CheckboxListTile(
                              value: item.checked,
                              onChanged: (value) {
                                final nextChecked = value ?? false;
                                ref
                                    .read(shoppingRepositoryProvider)
                                    .saveItem(
                                      item.copyWith(checked: nextChecked),
                                    );
                              },
                              title: Text(
                                item.name,
                                style: item.checked
                                    ? TextStyle(
                                        decoration: TextDecoration.lineThrough,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurfaceVariant,
                                      )
                                    : null,
                              ),
                              secondary: Text(
                                amountLabel,
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              controlAffinity: ListTileControlAffinity.leading,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
