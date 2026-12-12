import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/number_utils.dart';
import '../../../core/utils/unit_converter.dart';
import '../../inventory/data/inventory_providers.dart';
import '../../inventory/domain/inventory_item.dart';
import '../data/shopping_providers.dart';
import '../domain/compute_shopping_needs.dart';
import '../domain/shopping_item.dart';
import '../domain/shopping_range.dart';
import '../domain/shopping_urgency.dart';

/// Displays computed shopping needs with urgency grouping, color-coded urgency bars,
/// "Máš doma" stock section, and collapsible legend.
class ShoppingScreen extends ConsumerStatefulWidget {
  const ShoppingScreen({super.key});

  @override
  ConsumerState<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends ConsumerState<ShoppingScreen> {
  bool _legendExpanded = false;

  Future<void> _markPurchased(
    BuildContext context,
    WidgetRef ref,
    List<ShoppingNeedLine> lines,
    Set<String> checkedIds,
  ) async {
    final checkedLines = lines.where((line) {
      if (line.toBuy <= 0) return false;
      final id = aggregatedItemId(
        UnitConverter.normalizeName(line.name),
        line.unit.name,
      );
      return checkedIds.contains(id);
    }).toList();

    if (checkedLines.isEmpty) return;

    final inventoryItems = checkedLines.map((line) {
      return InventoryItem(
        id: IdGenerator.nextId(),
        name: line.name,
        amount: line.toBuy,
        unit: line.unit,
        updatedAt: DateTime.now(),
      );
    }).toList();

    await ref
        .read(inventoryRepositoryProvider)
        .addPurchasedItems(inventoryItems);
    await ref.read(shoppingRepositoryProvider).clearChecked();

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Přidáno ${inventoryItems.length} položek do skladu.',
          ),
        ),
      );
    }
  }

  Color _urgencyColor(BuildContext context, ShoppingUrgency urgency, bool isLate) {
    final theme = Theme.of(context);
    if (isLate || urgency == ShoppingUrgency.today || urgency == ShoppingUrgency.tomorrow) {
      return theme.colorScheme.error;
    }
    if (urgency == ShoppingUrgency.thisWeek) {
      return theme.colorScheme.tertiary;
    }
    if (urgency == ShoppingUrgency.thisMonth) {
      return theme.colorScheme.primary;
    }
    return theme.colorScheme.outline;
  }

  String _urgencyLabel(ShoppingUrgency urgency, bool isLate) {
    if (isLate) return AppStrings.groupLate;
    return switch (urgency) {
      ShoppingUrgency.late => AppStrings.groupLate,
      ShoppingUrgency.today || ShoppingUrgency.tomorrow => AppStrings.groupTodayTomorrow,
      ShoppingUrgency.thisWeek => AppStrings.groupThisWeek,
      ShoppingUrgency.thisMonth => AppStrings.groupThisMonth,
      ShoppingUrgency.later => AppStrings.groupLater,
    };
  }

  @override
  Widget build(BuildContext context) {
    final rangeMode = ref.watch(shoppingRangeProvider);
    final dateRange = ref.watch(shoppingDateRangeProvider);
    final deductInventory = ref.watch(deductInventoryProvider);
    final linesAsync = ref.watch(computedShoppingNeedsProvider);
    final storedItemsAsync = ref.watch(shoppingItemsStreamProvider);

    final storedItems = storedItemsAsync.value ?? const [];
    final checkedIds = {
      for (final item in storedItems)
        if (item.checked) item.id,
    };

    final allLines = linesAsync.value ?? const [];
    final toBuyLines = allLines.where((l) => l.toBuy > 0).toList();
    final inStockLines = allLines.where((l) => l.toBuy <= 0).toList();

    final checkedCount = toBuyLines.where((line) {
      final id = aggregatedItemId(
        UnitConverter.normalizeName(line.name),
        line.unit.name,
      );
      return checkedIds.contains(id);
    }).length;

    final theme = Theme.of(context);

    // Group toBuy lines by urgency category
    final grouped = <String, List<ShoppingNeedLine>>{};
    for (final line in toBuyLines) {
      final key = _urgencyLabel(line.urgency, line.isLate);
      grouped.putIfAbsent(key, () => []).add(line);
    }

    final groupOrder = [
      AppStrings.groupLate,
      AppStrings.groupTodayTomorrow,
      AppStrings.groupThisWeek,
      AppStrings.groupThisMonth,
      AppStrings.groupLater,
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.shoppingTitle),
        actions: [
          if (checkedCount > 0) ...[
            ElevatedButton.icon(
              onPressed: () =>
                  _markPurchased(context, ref, allLines, checkedIds),
              icon: const Icon(Icons.inventory),
              label: const Text(AppStrings.markPurchased),
            ),
            const SizedBox(width: 8),
            IconButton(
              tooltip: AppStrings.clearCheckedItems,
              icon: const Icon(Icons.cleaning_services_outlined),
              onPressed: () =>
                  ref.read(shoppingRepositoryProvider).clearChecked(),
            ),
          ],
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
            child: Row(
              children: [
                Expanded(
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
                const SizedBox(width: 12),
                FilterChip(
                  label: const Text(AppStrings.deductInventory),
                  selected: deductInventory,
                  onSelected: (val) {
                    ref.read(deductInventoryProvider.notifier).set(val);
                  },
                ),
              ],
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
                  style: theme.textTheme.titleMedium?.copyWith(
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
          ExpansionTile(
            title: const Text(AppStrings.legendTitle),
            initiallyExpanded: _legendExpanded,
            onExpansionChanged: (val) => setState(() => _legendExpanded = val),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                child: Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _LegendItem(
                      color: theme.colorScheme.error,
                      label: '${AppStrings.groupLate} / ${AppStrings.groupTodayTomorrow}',
                    ),
                    _LegendItem(
                      color: theme.colorScheme.tertiary,
                      label: AppStrings.groupThisWeek,
                    ),
                    _LegendItem(
                      color: theme.colorScheme.primary,
                      label: AppStrings.groupThisMonth,
                    ),
                    _LegendItem(
                      color: theme.colorScheme.outline,
                      label: AppStrings.groupLater,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const Divider(height: 1),
          Expanded(
            child: linesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('${AppStrings.errorGeneric}\n$error'),
                ),
              ),
              data: (needLines) {
                if (needLines.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.shopping_cart_outlined, size: 56),
                          const SizedBox(height: 12),
                          Text(
                            AppStrings.pastPeriodEmpty,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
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
                            toBuyLines.length,
                          ),
                          style: theme.textTheme.labelLarge,
                        ),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                        children: [
                          for (final groupTitle in groupOrder)
                            if (grouped.containsKey(groupTitle)) ...[
                              Padding(
                                padding: const EdgeInsets.fromLTRB(4, 12, 4, 6),
                                child: Text(
                                  groupTitle,
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: groupTitle == AppStrings.groupLate
                                        ? theme.colorScheme.error
                                        : theme.colorScheme.primary,
                                  ),
                                ),
                              ),
                              for (final line in grouped[groupTitle]!)
                                _ShoppingItemCard(
                                  line: line,
                                  checkedIds: checkedIds,
                                  urgencyColor: _urgencyColor(
                                    context,
                                    line.urgency,
                                    line.isLate,
                                  ),
                                  onChanged: (val) {
                                    final id = aggregatedItemId(
                                      UnitConverter.normalizeName(line.name),
                                      line.unit.name,
                                    );
                                    ref
                                        .read(shoppingRepositoryProvider)
                                        .saveItem(
                                          ShoppingItem(
                                            id: id,
                                            name: line.name,
                                            amount: line.toBuy,
                                            unit: line.unit,
                                            checked: val ?? false,
                                            sourceDate: line.firstNeededDate,
                                          ),
                                        );
                                  },
                                ),
                            ],
                          if (inStockLines.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            ExpansionTile(
                              title: Text(
                                '${AppStrings.inStockSection} (${inStockLines.length})',
                              ),
                              children: [
                                for (final line in inStockLines)
                                  ListTile(
                                    title: Text(line.name),
                                    subtitle: Text(
                                      '${AppStrings.neededLabel}: ${NumberUtils.formatAmount(line.needed)} ${line.unit.label} | ${AppStrings.inStockLabel}: ${NumberUtils.formatAmount(line.inStock)} ${line.unit.label}',
                                    ),
                                    trailing: Text(
                                      '0 ${line.unit.label}',
                                      style: TextStyle(
                                        color: theme.colorScheme.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ],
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

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, color: color),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _ShoppingItemCard extends StatelessWidget {
  const _ShoppingItemCard({
    required this.line,
    required this.checkedIds,
    required this.urgencyColor,
    required this.onChanged,
  });

  final ShoppingNeedLine line;
  final Set<String> checkedIds;
  final Color urgencyColor;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final id = aggregatedItemId(
      UnitConverter.normalizeName(line.name),
      line.unit.name,
    );
    final isChecked = checkedIds.contains(id);
    final toBuyLabel =
        '${NumberUtils.formatAmount(line.toBuy)} ${line.unit.label}';
    final neededLabel =
        '${NumberUtils.formatAmount(line.needed)} ${line.unit.label}';
    final inStockLabel =
        '${NumberUtils.formatAmount(line.inStock)} ${line.unit.label}';

    return Card(
      clipBehavior: Clip.antiAlias,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(width: 6, color: urgencyColor),
            Expanded(
              child: CheckboxListTile(
                value: isChecked,
                onChanged: onChanged,
                title: Text(
                  line.name,
                  style: isChecked
                      ? TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: theme.colorScheme.onSurfaceVariant,
                        )
                      : theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                ),
                subtitle: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Text(
                      '${AppStrings.neededLabel}: $neededLabel | ${AppStrings.inStockLabel}: $inStockLabel',
                      style: theme.textTheme.bodySmall,
                    ),
                    if (line.isLate)
                      Tooltip(
                        message: AppStrings.shoppingLateWarning,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.warning_amber_rounded,
                                size: 14, color: theme.colorScheme.error),
                            const SizedBox(width: 4),
                            Text(
                              AppStrings.shoppingLateWarning,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.error,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      )
                    else if (line.buyByDate != null)
                      Text(
                        AppStrings.buyByDateLabel(
                          AppDateUtils.formatDayHeader(line.buyByDate!),
                        ),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
                secondary: Text(
                  toBuyLabel,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: urgencyColor,
                  ),
                ),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
