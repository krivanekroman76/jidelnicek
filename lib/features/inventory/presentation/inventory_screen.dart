import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/number_utils.dart';
import '../../../core/utils/unit_converter.dart';
import '../../recipes/domain/ingredient.dart';
import '../data/inventory_providers.dart';
import '../domain/inventory_item.dart';

/// Screen for viewing, searching, and managing pantry inventory (Sklad).
class InventoryScreen extends ConsumerWidget {
  const InventoryScreen({super.key});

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(inventoryListProvider);
    final query = ref.watch(inventorySearchQueryProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.inventoryTitle),
      ),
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
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) =>
                  Center(child: Text('${AppStrings.errorGeneric}\n$err')),
              data: (allItems) {
                final normalizedQuery = UnitConverter.normalizeName(query);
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
                        subtitle: item.note.isNotEmpty ? Text(item.note) : null,
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove_circle_outline),
                              onPressed: () => ref
                                  .read(inventoryRepositoryProvider)
                                  .adjustAmount(item.id, -step),
                            ),
                            Container(
                              constraints: const BoxConstraints(minWidth: 60),
                              child: Text(
                                '${NumberUtils.formatAmount(item.amount)} ${item.unit.label}',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.titleSmall?.copyWith(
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
    );
  }
}
