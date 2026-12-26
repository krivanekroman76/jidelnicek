import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/number_utils.dart';
import '../../../core/utils/unit_converter.dart';
import '../../recipes/data/recipe_providers.dart';
import '../../recipes/domain/ingredient.dart';
import '../../shopping/data/staple_providers.dart';
import '../../shopping/domain/staple.dart';
import '../../shopping/domain/staple_suggestions.dart';
import '../data/inventory_lot_providers.dart';
import '../data/inventory_providers.dart';
import '../data/perishable_profile_providers.dart';
import '../domain/inventory_item.dart';
import '../domain/inventory_lot.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_suggestions.dart';

/// Screen for viewing, searching, and managing pantry inventory (Zásoby, Rychle se kazící, Základní zásoby).
class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key});

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen> {
  Future<void> _openFormDialog(
    BuildContext context,
    WidgetRef ref, [
    InventoryItem? existing,
  ]) async {
    final nameController = TextEditingController(text: existing?.name ?? '');
    final amountController = TextEditingController(
      text: existing != null ? NumberUtils.formatAmount(existing.amount) : '1',
    );
    final noteController = TextEditingController(text: existing?.note ?? '');
    var selectedUnit = existing?.unit ?? IngredientUnit.g;

    final result = await showDialog<InventoryItem>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(
            existing == null
                ? AppStrings.newInventoryItem
                : AppStrings.editInventoryItem,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.itemNameLabel,
                  ),
                  autofocus: existing == null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: AppStrings.itemAmountLabel,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: DropdownButtonFormField<IngredientUnit>(
                        initialValue: selectedUnit,
                        decoration: const InputDecoration(
                          labelText: AppStrings.ingredientUnitLabel,
                        ),
                        items: [
                          for (final unit in IngredientUnit.values)
                            DropdownMenuItem(
                              value: unit,
                              child: Text(unit.label),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => selectedUnit = val);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.ingredientNoteLabel,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text(AppStrings.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                if (name.isEmpty) return;
                final amount = double.tryParse(
                      amountController.text.replaceAll(',', '.'),
                    ) ??
                    1.0;

                final item = InventoryItem(
                  id: existing?.id ?? IdGenerator.nextId(),
                  name: name,
                  amount: amount,
                  unit: selectedUnit,
                  note: noteController.text.trim(),
                  updatedAt: DateTime.now(),
                );
                Navigator.of(dialogContext).pop(item);
              },
              child: const Text(AppStrings.save),
            ),
          ],
        ),
      ),
    );

    if (result == null) return;
    await ref.read(inventoryRepositoryProvider).saveItem(result);
  }

  Future<void> _convertToStaple(
    BuildContext context,
    WidgetRef ref,
    InventoryItem item,
  ) async {
    final staple = Staple(
      id: IdGenerator.nextId(),
      normalizedName: UnitConverter.normalizeName(item.name),
      displayName: item.name,
      status: StapleStatus.inStock,
      updatedAt: DateTime.now(),
    );
    await ref.read(stapleRepositoryProvider).saveStaple(staple);
    await ref.read(inventoryRepositoryProvider).deleteItem(item.id);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Položka „${item.name}“ byla převedena na základní zásobu.',
          ),
        ),
      );
    }
  }

  Future<void> _transferToPerishable(
    BuildContext context,
    WidgetRef ref,
    InventoryItem item,
  ) async {
    var selectedDate = DateTime.now().add(const Duration(days: 7));
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Přesunout „${item.name}“ do Rychle se kazících'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Spotřebovat do: ${AppDateUtils.formatDayHeader(selectedDate)}',
                    ),
                  ),
                    TextButton(
                      onPressed: () async {
                        final firstDate =
                            DateTime.now().subtract(const Duration(days: 365));
                        final lastDate =
                            DateTime.now().add(const Duration(days: 365 * 5));
                        final initialDate = selectedDate.isBefore(firstDate)
                            ? firstDate
                            : (selectedDate.isAfter(lastDate)
                                ? lastDate
                                : selectedDate);

                        final picked = await showDatePicker(
                          context: context,
                          initialDate: initialDate,
                          firstDate: firstDate,
                          lastDate: lastDate,
                          locale: const Locale('cs'),
                        );
                        if (picked != null) {
                          setState(() => selectedDate = picked);
                        }
                      },
                      child: const Text('Změnit datum'),
                    ),
                ],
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
              child: const Text('Přesunout'),
            ),
          ],
        ),
      ),
    );

    if (confirmed != true) return;

    final lot = InventoryLot(
      id: IdGenerator.nextId(),
      normalizedName: UnitConverter.normalizeName(item.name),
      displayName: item.name,
      amount: item.amount,
      unit: item.unit,
      boughtOn: DateTime.now(),
      usableUntil: selectedDate,
      note: item.note,
    );

    await ref.read(inventoryLotRepositoryProvider).saveLot(lot);
    await ref.read(inventoryRepositoryProvider).deleteItem(item.id);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Položka „${item.name}“ byla přesunuta do Rychle se kazících.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(inventoryListProvider);
    final query = ref.watch(inventorySearchQueryProvider);
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(AppStrings.inventoryTitle),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: AppStrings.inventoryTabCounted),
              Tab(text: 'Rychle se kazící'),
              Tab(text: AppStrings.inventoryTabStaples),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Tab 1: Counted inventory items
            Scaffold(
              floatingActionButton: FloatingActionButton.extended(
                onPressed: () => _openFormDialog(context, ref),
                icon: const Icon(Icons.add),
                label: const Text(AppStrings.add),
              ),
              body: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: AppStrings.searchInventoryHint,
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: query.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear),
                                onPressed: () => ref
                                    .read(inventorySearchQueryProvider.notifier)
                                    .setQuery(''),
                              )
                            : null,
                      ),
                      onChanged: (val) => ref
                          .read(inventorySearchQueryProvider.notifier)
                          .setQuery(val),
                    ),
                  ),
                  const Divider(height: 1),
                  Expanded(
                    child: itemsAsync.when(
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      error: (err, _) => Center(
                          child: Text('${AppStrings.errorGeneric}\n$err')),
                      data: (allItems) {
                        final normalizedQuery =
                            UnitConverter.normalizeName(query);
                        final filtered = allItems.where((item) {
                          if (normalizedQuery.isEmpty) return true;
                          return UnitConverter.normalizeName(item.name)
                              .contains(normalizedQuery);
                        }).toList();

                        if (filtered.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.inventory_2_outlined, size: 56),
                                  SizedBox(height: 12),
                                  Text(
                                    AppStrings.noInventoryTitle,
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    AppStrings.noInventorySubtitle,
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
                          itemCount: filtered.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 8),
                          itemBuilder: (context, index) {
                            final item = filtered[index];
                            final step = item.unit == IngredientUnit.kg ||
                                    item.unit == IngredientUnit.l
                                ? 0.1
                                : 1.0;

                            return Card(
                              child: ListTile(
                                title: Text(
                                  item.name,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: item.note.isNotEmpty
                                    ? Text(item.note)
                                    : null,
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove_circle_outline,
                                      ),
                                      onPressed: () => ref
                                          .read(inventoryRepositoryProvider)
                                          .adjustAmount(item.id, -step),
                                    ),
                                    Container(
                                      constraints:
                                          const BoxConstraints(minWidth: 60),
                                      child: Text(
                                        '${NumberUtils.formatAmount(item.amount)} ${item.unit.label}',
                                        textAlign: TextAlign.center,
                                        style: theme.textTheme.titleSmall
                                            ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.add_circle_outline),
                                      onPressed: () => ref
                                          .read(inventoryRepositoryProvider)
                                          .adjustAmount(item.id, step),
                                    ),
                                    IconButton(
                                      tooltip: 'Přesunout do Rychle se kazících',
                                      icon: const Icon(Icons.timer_outlined),
                                      onPressed: () => _transferToPerishable(
                                        context,
                                        ref,
                                        item,
                                      ),
                                    ),
                                    IconButton(
                                      tooltip: AppStrings.convertToStapleAction,
                                      icon: const Icon(Icons.label_outlined),
                                      onPressed: () => _convertToStaple(
                                        context,
                                        ref,
                                        item,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.edit_outlined),
                                      onPressed: () =>
                                          _openFormDialog(context, ref, item),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline),
                                      onPressed: () => ref
                                          .read(inventoryRepositoryProvider)
                                          .deleteItem(item.id),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            // Tab 2: Perishable Lots (Rychle se kazící)
            const _PerishableLotsTab(),
            // Tab 3: Staples (Základní zásoby)
            const _ShoppingStapleTab(),
          ],
        ),
      ),
    );
  }
}

class _PerishableLotsTab extends ConsumerStatefulWidget {
  const _PerishableLotsTab();

  @override
  ConsumerState<_PerishableLotsTab> createState() => _PerishableLotsTabState();
}

class _PerishableLotsTabState extends ConsumerState<_PerishableLotsTab> {
  Future<void> _addLotDialog(BuildContext context, WidgetRef ref) async {
    final nameController = TextEditingController();
    final amountController = TextEditingController(text: '1');
    final noteController = TextEditingController();
    var selectedUnit = IngredientUnit.pcs;
    var selectedDate = DateTime.now().add(const Duration(days: 7));

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Přidat rychle se kazící položku'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.itemNameLabel,
                  ),
                  autofocus: true,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: AppStrings.itemAmountLabel,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: DropdownButtonFormField<IngredientUnit>(
                        initialValue: selectedUnit,
                        decoration: const InputDecoration(
                          labelText: AppStrings.ingredientUnitLabel,
                        ),
                        items: [
                          for (final unit in IngredientUnit.values)
                            DropdownMenuItem(
                              value: unit,
                              child: Text(unit.label),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => selectedUnit = val);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.ingredientNoteLabel,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Spotřebovat do: ${AppDateUtils.formatDayHeader(selectedDate)}',
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final firstDate =
                            DateTime.now().subtract(const Duration(days: 365));
                        final lastDate =
                            DateTime.now().add(const Duration(days: 365 * 5));
                        final initialDate = selectedDate.isBefore(firstDate)
                            ? firstDate
                            : (selectedDate.isAfter(lastDate)
                                ? lastDate
                                : selectedDate);

                        final picked = await showDatePicker(
                          context: context,
                          initialDate: initialDate,
                          firstDate: firstDate,
                          lastDate: lastDate,
                          locale: const Locale('cs'),
                        );
                        if (picked != null) {
                          setState(() => selectedDate = picked);
                        }
                      },
                      child: const Text('Změnit datum'),
                    ),
                  ],
                ),
              ],
            ),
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

    if (confirmed != true) return;
    final name = nameController.text.trim();
    if (name.isEmpty) return;
    final amount = double.tryParse(
          amountController.text.replaceAll(',', '.'),
        ) ??
        1.0;

    final lot = InventoryLot(
      id: IdGenerator.nextId(),
      normalizedName: UnitConverter.normalizeName(name),
      displayName: name,
      amount: amount,
      unit: selectedUnit,
      boughtOn: DateTime.now(),
      usableUntil: selectedDate,
      note: noteController.text.trim(),
    );
    await ref.read(inventoryLotRepositoryProvider).saveLot(lot);
  }

  Future<void> _openLotFormDialog(
    BuildContext context,
    WidgetRef ref,
    InventoryLot existing,
  ) async {
    final amountController = TextEditingController(
      text: NumberUtils.formatAmount(existing.amount),
    );
    final noteController = TextEditingController(text: existing.note);
    var selectedUnit = existing.unit;
    var selectedDate = existing.usableUntil;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text('Upravit „${existing.displayName}“'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: amountController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: AppStrings.itemAmountLabel,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 3,
                      child: DropdownButtonFormField<IngredientUnit>(
                        initialValue: selectedUnit,
                        decoration: const InputDecoration(
                          labelText: AppStrings.ingredientUnitLabel,
                        ),
                        items: [
                          for (final unit in IngredientUnit.values)
                            DropdownMenuItem(
                              value: unit,
                              child: Text(unit.label),
                            ),
                        ],
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => selectedUnit = val);
                          }
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: noteController,
                  decoration: const InputDecoration(
                    labelText: AppStrings.ingredientNoteLabel,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Spotřebovat do: ${AppDateUtils.formatDayHeader(selectedDate)}',
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final firstDate =
                            DateTime.now().subtract(const Duration(days: 365));
                        final lastDate =
                            DateTime.now().add(const Duration(days: 365 * 5));
                        final initialDate = selectedDate.isBefore(firstDate)
                            ? firstDate
                            : (selectedDate.isAfter(lastDate)
                                ? lastDate
                                : selectedDate);

                        final picked = await showDatePicker(
                          context: context,
                          initialDate: initialDate,
                          firstDate: firstDate,
                          lastDate: lastDate,
                          locale: const Locale('cs'),
                        );
                        if (picked != null) {
                          setState(() => selectedDate = picked);
                        }
                      },
                      child: const Text('Změnit datum'),
                    ),
                  ],
                ),
              ],
            ),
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

    if (confirmed != true) return;
    final amount = double.tryParse(
          amountController.text.replaceAll(',', '.'),
        ) ??
        existing.amount;

    final updated = existing.copyWith(
      amount: amount,
      unit: selectedUnit,
      usableUntil: selectedDate,
      note: noteController.text.trim(),
    );
    await ref.read(inventoryLotRepositoryProvider).saveLot(updated);
  }

  Future<void> _transferToCounted(
    BuildContext context,
    WidgetRef ref,
    InventoryLot lot,
  ) async {
    final item = InventoryItem(
      id: lot.id,
      name: lot.displayName,
      amount: lot.amount,
      unit: lot.unit,
      note: lot.note,
      updatedAt: DateTime.now(),
    );
    await ref.read(inventoryRepositoryProvider).saveItem(item);
    await ref.read(inventoryLotRepositoryProvider).deleteLot(lot.id);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Položka „${lot.displayName}“ byla přesunuta do běžných zásob.',
          ),
        ),
      );
    }
  }

  Future<void> _convertToStapleFromLot(
    BuildContext context,
    WidgetRef ref,
    InventoryLot lot,
  ) async {
    final staple = Staple(
      id: lot.id,
      normalizedName: lot.normalizedName,
      displayName: lot.displayName,
      status: StapleStatus.inStock,
      updatedAt: DateTime.now(),
    );
    await ref.read(stapleRepositoryProvider).saveStaple(staple);
    await ref.read(inventoryLotRepositoryProvider).deleteLot(lot.id);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Položka „${lot.displayName}“ byla převedena na základní zásobu.',
          ),
        ),
      );
    }
  }

  Future<void> _suggestPerishablesDialog(
    BuildContext context,
    WidgetRef ref,
  ) async {
    final recipes = ref.read(recipesListProvider).value ?? const [];
    final profiles = ref.read(perishableProfilesStreamProvider).value ?? const [];
    final existingNorms = {for (final p in profiles) p.normalizedName};

    final suggestions = suggestPerishablesFromRecipes(recipes, existingNorms);
    if (suggestions.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Všechny navržené rychle se kazící položky z receptů již existují.',
            ),
          ),
        );
      }
      return;
    }

    final selected = Set<PerishableProfile>.from(suggestions);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text('Navrhnout rychle se kazící z receptů'),
          content: SizedBox(
            width: 380,
            height: 300,
            child: ListView(
              children: [
                for (final prof in suggestions)
                  CheckboxListTile(
                    title: Text(prof.displayName),
                    subtitle:
                        Text('Doba spotřeby: ${prof.defaultUsableDays} dní'),
                    value: selected
                        .any((p) => p.normalizedName == prof.normalizedName),
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          selected.add(prof);
                        } else {
                          selected.removeWhere(
                            (p) => p.normalizedName == prof.normalizedName,
                          );
                        }
                      });
                    },
                  ),
              ],
            ),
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

    if (confirmed != true) return;
    await ref
        .read(perishableProfileRepositoryProvider)
        .addProfiles(selected.toList());
  }

  Future<void> _discardExpired(WidgetRef ref, List<InventoryLot> lots) async {
    final now = DateTime.now();
    for (final lot in lots) {
      if (lot.usableUntil.isBefore(AppDateUtils.dateOnly(now))) {
        await ref.read(inventoryLotRepositoryProvider).deleteLot(lot.id);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final lotsAsync = ref.watch(inventoryLotsStreamProvider);
    final theme = Theme.of(context);
    final now = DateTime.now();
    final today = AppDateUtils.dateOnly(now);
    final tomorrow = today.add(const Duration(days: 1));

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addLotDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Přidat'),
      ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          TextButton.icon(
            onPressed: () => _suggestPerishablesDialog(context, ref),
            icon: const Icon(Icons.auto_awesome_outlined),
            label: const Text('Navrhnout z receptů'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: lotsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('${AppStrings.errorGeneric}\n$err')),
        data: (lots) {
          if (lots.isEmpty) {
            return const Center(
              child: Text('Žádné rychle se kazící položky v zásobách.'),
            );
          }

          final expiredCount =
              lots.where((l) => l.usableUntil.isBefore(today)).length;

          return Column(
            children: [
              if (expiredCount > 0)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.colorScheme.errorContainer,
                      foregroundColor: theme.colorScheme.onErrorContainer,
                    ),
                    onPressed: () => _discardExpired(ref, lots),
                    icon: const Icon(Icons.delete_sweep),
                    label: Text('Vyhodit prošlé ($expiredCount)'),
                  ),
                ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: lots.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final lot = lots[index];
                    final isExpired = lot.usableUntil.isBefore(today);
                    final isExpiringSoon =
                        lot.usableUntil.isAtSameMomentAs(today) ||
                            lot.usableUntil.isAtSameMomentAs(tomorrow);

                    Color? chipColor;
                    String chipText;
                    if (isExpired) {
                      chipText =
                          'Prošlé (${AppDateUtils.formatDayHeader(lot.usableUntil)})';
                      chipColor = theme.colorScheme.errorContainer;
                    } else if (isExpiringSoon) {
                      chipText =
                          'Spotřebovat brzy (${AppDateUtils.formatDayHeader(lot.usableUntil)})';
                      chipColor = theme.colorScheme.tertiaryContainer;
                    } else {
                      chipText =
                          'Spotřebovat do: ${AppDateUtils.formatDayHeader(lot.usableUntil)}';
                      chipColor = theme.colorScheme.primaryContainer;
                    }

                    return Card(
                      color: isExpired
                          ? theme.colorScheme.surfaceContainerHighest
                              .withValues(alpha: 0.5)
                          : null,
                      child: ListTile(
                        title: Text(
                          lot.displayName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            decoration:
                                isExpired ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Chip(
                              label: Text(chipText),
                              backgroundColor: chipColor,
                              visualDensity: VisualDensity.compact,
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${NumberUtils.formatAmount(lot.amount)} ${lot.unit.label}',
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              tooltip: 'Přesunout do běžných zásob',
                              icon: const Icon(Icons.inventory_2_outlined),
                              onPressed: () =>
                                  _transferToCounted(context, ref, lot),
                            ),
                            IconButton(
                              tooltip: 'Převést na základní zásobu',
                              icon: const Icon(Icons.label_outlined),
                              onPressed: () =>
                                  _convertToStapleFromLot(context, ref, lot),
                            ),
                            IconButton(
                              tooltip: 'Upravit položku',
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () =>
                                  _openLotFormDialog(context, ref, lot),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline),
                              onPressed: () => ref
                                  .read(inventoryLotRepositoryProvider)
                                  .deleteLot(lot.id),
                            ),
                          ],
                        ),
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

class _ShoppingStapleTab extends ConsumerStatefulWidget {
  const _ShoppingStapleTab();

  @override
  ConsumerState<_ShoppingStapleTab> createState() => _ShoppingStapleTabState();
}

class _ShoppingStapleTabState extends ConsumerState<_ShoppingStapleTab> {
  Future<void> _addStapleDialog(BuildContext context, WidgetRef ref) async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.addStapleTitle),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: AppStrings.itemNameLabel,
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(null),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () =>
                Navigator.of(dialogContext).pop(controller.text.trim()),
            child: const Text(AppStrings.save),
          ),
        ],
      ),
    );

    if (name == null || name.isEmpty) return;

    final staple = Staple(
      id: IdGenerator.nextId(),
      normalizedName: UnitConverter.normalizeName(name),
      displayName: name,
      status: StapleStatus.inStock,
      updatedAt: DateTime.now(),
    );

    await ref.read(stapleRepositoryProvider).saveStaple(staple);
  }

  Future<void> _suggestStaplesDialog(BuildContext context, WidgetRef ref) async {
    final recipes = ref.read(recipesListProvider).value ?? const [];
    final staples = ref.read(staplesStreamProvider).value ?? const [];
    final existingNorms = {for (final s in staples) s.normalizedName};

    final suggestions = suggestStaplesFromRecipes(recipes, existingNorms);
    if (suggestions.isEmpty) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Všechny navržené základní zásoby z receptů již existují.',
            ),
          ),
        );
      }
      return;
    }

    final selected = Set<String>.from(suggestions);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text(AppStrings.suggestStaplesTitle),
          content: SizedBox(
            width: 360,
            height: 300,
            child: ListView(
              children: [
                for (final name in suggestions)
                  CheckboxListTile(
                    title: Text(name),
                    value: selected.contains(name),
                    onChanged: (val) {
                      setState(() {
                        if (val == true) {
                          selected.add(name);
                        } else {
                          selected.remove(name);
                        }
                      });
                    },
                  ),
              ],
            ),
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

    if (confirmed != true) return;

    final newStaples = selected.map((name) {
      return Staple(
        id: IdGenerator.nextId(),
        normalizedName: UnitConverter.normalizeName(name),
        displayName: name,
        status: StapleStatus.inStock,
        updatedAt: DateTime.now(),
      );
    }).toList();

    await ref.read(stapleRepositoryProvider).addStaples(newStaples);
  }

  Future<void> _convertFromStaple(
    BuildContext context,
    WidgetRef ref,
    Staple staple,
  ) async {
    final item = InventoryItem(
      id: staple.id,
      name: staple.displayName,
      amount: 1.0,
      unit: IngredientUnit.pcs,
      updatedAt: DateTime.now(),
    );
    await ref.read(inventoryRepositoryProvider).saveItem(item);
    await ref.read(stapleRepositoryProvider).deleteStaple(staple.id);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Základní zásoba „${staple.displayName}“ byla převedena na běžnou zásobu.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final staplesAsync = ref.watch(staplesStreamProvider);
    final theme = Theme.of(context);

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _addStapleDialog(context, ref),
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.add),
      ),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          TextButton.icon(
            onPressed: () => _suggestStaplesDialog(context, ref),
            icon: const Icon(Icons.auto_awesome_outlined),
            label: const Text('Navrhnout z receptů'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: staplesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('${AppStrings.errorGeneric}\n$err')),
        data: (staples) {
          if (staples.isEmpty) {
            return const Center(
              child: Text('Žádné základní zásoby.'),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
            itemCount: staples.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final staple = staples[index];
              return Card(
                child: ListTile(
                  title: Text(
                    staple.displayName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Převést na běžnou zásobu',
                        icon: const Icon(Icons.inventory_2_outlined),
                        onPressed: () =>
                            _convertFromStaple(context, ref, staple),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => ref
                            .read(stapleRepositoryProvider)
                            .deleteStaple(staple.id),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
