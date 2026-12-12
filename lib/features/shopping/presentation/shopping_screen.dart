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
/// "Máš doma" stock section, and editable purchased amounts for inventory transfer.
class ShoppingScreen extends ConsumerStatefulWidget {
  const ShoppingScreen({super.key});

  @override
  ConsumerState<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends ConsumerState<ShoppingScreen> {
  bool _legendExpanded = false;
  final Map<String, double> _editedAmounts = {};

  double _getEffectiveAmount(ShoppingNeedLine line) {
    final id = aggregatedItemId(
      UnitConverter.normalizeName(line.name),
      line.unit.name,
    );
    return _editedAmounts[id] ?? (line.toBuy > 0 ? line.toBuy : line.needed);
  }

  Future<void> _editAmount(
    BuildContext context,
    ShoppingNeedLine line,
  ) async {
    final id = aggregatedItemId(
      UnitConverter.normalizeName(line.name),
      line.unit.name,
    );
    final currentVal = _getEffectiveAmount(line);
    final controller =
        TextEditingController(text: NumberUtils.formatAmount(currentVal));

    final result = await showDialog<double>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('${AppStrings.editPurchasedAmount}: ${line.name}'),
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(
            labelText: AppStrings.purchasedAmountLabel,
            suffixText: line.unit.label,
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(null),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              final val = double.tryParse(
                    controller.text.replaceAll(',', '.'),
                  ) ??
                  currentVal;
              Navigator.of(dialogContext).pop(val);
            },
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );

    if (result != null) {
      setState(() {
        _editedAmounts[id] = result;
      });
    }
  }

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

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => _ConfirmPurchaseDialog(
        checkedLines: checkedLines,
        editedAmounts: _editedAmounts,
      ),
    );

    if (confirmed != true || !context.mounted) return;

    final inventoryItems = checkedLines.map((line) {
      final amount = _getEffectiveAmount(line);
      return InventoryItem(
        id: IdGenerator.nextId(),
        name: line.name,
        amount: amount,
        unit: line.unit,
        updatedAt: DateTime.now(),
      );
    }).toList();

    await ref
        .read(inventoryRepositoryProvider)
        .addPurchasedItems(inventoryItems);
    await ref.read(shoppingRepositoryProvider).clearChecked();

    setState(() {
      _editedAmounts.clear();
    });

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

  Color _urgencyColor(
    BuildContext context,
    ShoppingUrgency urgency,
    bool isLate,
  ) {
    final theme = Theme.of(context);
    if (isLate ||
        urgency == ShoppingUrgency.today ||
        urgency == ShoppingUrgency.tomorrow) {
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
      ShoppingUrgency.today ||
      ShoppingUrgency.tomorrow =>
        AppStrings.groupTodayTomorrow,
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
              label: Text(AppStrings.markPurchased),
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
                      label:
                          '${AppStrings.groupLate} / ${AppStrings.groupTodayTomorrow}',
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
                                  effectiveAmount: _getEffectiveAmount(line),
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
                                            amount: _getEffectiveAmount(line),
                                            unit: line.unit,
                                            checked: val ?? false,
                                            sourceDate: line.firstNeededDate,
                                          ),
                                        );
                                  },
                                  onEdit: () => _editAmount(context, line),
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
    required this.effectiveAmount,
    required this.urgencyColor,
    required this.onChanged,
    required this.onEdit,
  });

  final ShoppingNeedLine line;
  final Set<String> checkedIds;
  final double effectiveAmount;
  final Color urgencyColor;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final id = aggregatedItemId(
      UnitConverter.normalizeName(line.name),
      line.unit.name,
    );
    final isChecked = checkedIds.contains(id);
    final amountLabel =
        '${NumberUtils.formatAmount(effectiveAmount)} ${line.unit.label}';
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
                title: Row(
                  children: [
                    Expanded(
                      child: Text(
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
                    ),
                    IconButton(
                      tooltip: AppStrings.editPurchasedAmount,
                      icon: const Icon(Icons.edit_outlined, size: 18),
                      visualDensity: VisualDensity.compact,
                      onPressed: onEdit,
                    ),
                  ],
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
                  amountLabel,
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

class _ConfirmPurchaseDialog extends StatefulWidget {
  const _ConfirmPurchaseDialog({
    required this.checkedLines,
    required this.editedAmounts,
  });

  final List<ShoppingNeedLine> checkedLines;
  final Map<String, double> editedAmounts;

  @override
  State<_ConfirmPurchaseDialog> createState() => _ConfirmPurchaseDialogState();
}

class _ConfirmPurchaseDialogState extends State<_ConfirmPurchaseDialog> {
  late final Map<String, TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();
    _controllers = {
      for (final line in widget.checkedLines)
        aggregatedItemId(
          UnitConverter.normalizeName(line.name),
          line.unit.name,
        ): TextEditingController(
          text: NumberUtils.formatAmount(
            widget.editedAmounts[aggregatedItemId(
                  UnitConverter.normalizeName(line.name),
                  line.unit.name,
                )] ??
                (line.toBuy > 0 ? line.toBuy : line.needed),
          ),
        ),
    };
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppStrings.confirmPurchaseTitle),
      content: SizedBox(
        width: 425,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(AppStrings.confirmPurchaseSubtitle),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 320),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: widget.checkedLines.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final line = widget.checkedLines[index];
                  final id = aggregatedItemId(
                    UnitConverter.normalizeName(line.name),
                    line.unit.name,
                  );
                  final controller = _controllers[id]!;

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            line.name,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 100,
                          child: TextField(
                            controller: controller,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            decoration: InputDecoration(
                              isDense: true,
                              suffixText: line.unit.label,
                            ),
                            onChanged: (val) {
                              final parsed = double.tryParse(
                                val.replaceAll(',', '.'),
                              );
                              if (parsed != null) {
                                widget.editedAmounts[id] = parsed;
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: const Text(AppStrings.cancel),
        ),
        ElevatedButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: const Text(AppStrings.markPurchased),
        ),
      ],
    );
  }
}
