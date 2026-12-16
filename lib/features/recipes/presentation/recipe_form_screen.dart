import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants.dart';
import '../../../core/strings.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/number_utils.dart';
import '../../planner/domain/meal_slot.dart';
import '../data/recipe_providers.dart';
import '../domain/dish_role.dart';
import '../domain/ingredient.dart';
import '../domain/prep_type.dart';
import '../domain/recipe.dart';
import '../domain/recipe_step.dart';

class _IngredientRowDraft {
  _IngredientRowDraft({
    String group = '',
    String name = '',
    String amount = '1',
    this.unit = IngredientUnit.g,
    String note = '',
    this.needsFresh = false,
  })  : groupController = TextEditingController(text: group),
        nameController = TextEditingController(text: name),
        amountController = TextEditingController(text: amount),
        noteController = TextEditingController(text: note);

  final TextEditingController groupController;
  final TextEditingController nameController;
  final TextEditingController amountController;
  IngredientUnit unit;
  final TextEditingController noteController;
  bool needsFresh;

  void dispose() {
    groupController.dispose();
    nameController.dispose();
    amountController.dispose();
    noteController.dispose();
  }
}

class _StepRowDraft {
  _StepRowDraft({
    String text = '',
    String timerMinutes = '',
  })  : textController = TextEditingController(text: text),
        timerController = TextEditingController(text: timerMinutes);

  final TextEditingController textController;
  final TextEditingController timerController;

  void dispose() {
    textController.dispose();
    timerController.dispose();
  }
}

/// Screen for creating a new recipe or editing an existing one.
class RecipeFormScreen extends ConsumerStatefulWidget {
  const RecipeFormScreen({
    super.key,
    this.recipeId,
  });

  final String? recipeId;

  bool get isEditing => recipeId != null;

  @override
  ConsumerState<RecipeFormScreen> createState() => _RecipeFormScreenState();
}

class _RecipeFormScreenState extends ConsumerState<RecipeFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _servingsController =
      TextEditingController(text: AppConstants.defaultServings.toString());
  final _prepMinutesController = TextEditingController(text: '0');
  final _cookMinutesController = TextEditingController(text: '0');
  final _tagsController = TextEditingController();
  final _sourceController = TextEditingController();
  final _shelfLifeDaysController = TextEditingController(text: '');
  final _mealsPerBatchController = TextEditingController(text: '1');

  DishRole _selectedRole = DishRole.main;
  bool _standalone = true;
  PrepType _selectedPrepType = PrepType.cook;

  final Set<MealSlot> _selectedCourses = {};
  final List<_IngredientRowDraft> _ingredientDrafts = [];
  final List<_StepRowDraft> _stepDrafts = [];

  bool _cooked = false;
  bool _isLoading = false;
  bool _isSaving = false;
  DateTime? _existingCreatedAt;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      _loadExistingRecipe();
    } else {
      _ingredientDrafts.add(_IngredientRowDraft());
      _stepDrafts.add(_StepRowDraft());
    }
  }

  Future<void> _loadExistingRecipe() async {
    setState(() => _isLoading = true);
    try {
      final recipe =
          await ref.read(recipeRepositoryProvider).getRecipe(widget.recipeId!);
      if (!mounted) return;
      if (recipe != null) {
        _existingCreatedAt = recipe.createdAt;
        _titleController.text = recipe.title;
        _descriptionController.text = recipe.description;
        _servingsController.text = recipe.servings.toString();
        _prepMinutesController.text = recipe.prepMinutes.toString();
        _cookMinutesController.text = recipe.cookMinutes.toString();
        _tagsController.text = recipe.tags.join(', ');
        _sourceController.text = recipe.source ?? '';
        _cooked = recipe.cooked;
        _selectedRole = recipe.role;
        _standalone = recipe.standalone;
        _selectedPrepType = recipe.prepType;
        _shelfLifeDaysController.text = recipe.shelfLifeDays?.toString() ?? '';
        _mealsPerBatchController.text = recipe.mealsPerBatch.toString();
        _selectedCourses
          ..clear()
          ..addAll(recipe.courses);

        for (final ing in recipe.ingredients) {
          _ingredientDrafts.add(
            _IngredientRowDraft(
              group: ing.group ?? '',
              name: ing.name,
              amount: NumberUtils.formatAmount(ing.amount),
              unit: ing.unit,
              note: ing.note,
              needsFresh: ing.needsFresh,
            ),
          );
        }
        if (_ingredientDrafts.isEmpty) {
          _ingredientDrafts.add(_IngredientRowDraft());
        }

        for (final step in recipe.steps) {
          _stepDrafts.add(
            _StepRowDraft(
              text: step.text,
              timerMinutes: step.timerMinutes?.toString() ?? '',
            ),
          );
        }
        if (_stepDrafts.isEmpty) {
          _stepDrafts.add(_StepRowDraft());
        }
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _servingsController.dispose();
    _prepMinutesController.dispose();
    _cookMinutesController.dispose();
    _tagsController.dispose();
    _sourceController.dispose();
    _shelfLifeDaysController.dispose();
    _mealsPerBatchController.dispose();
    for (final draft in _ingredientDrafts) {
      draft.dispose();
    }
    for (final draft in _stepDrafts) {
      draft.dispose();
    }
    super.dispose();
  }

  void _addIngredientRow() {
    setState(() {
      _ingredientDrafts.add(_IngredientRowDraft());
    });
  }

  void _removeIngredientRow(int index) {
    setState(() {
      final removed = _ingredientDrafts.removeAt(index);
      removed.dispose();
    });
  }

  void _addStepRow() {
    setState(() {
      _stepDrafts.add(_StepRowDraft());
    });
  }

  void _removeStepRow(int index) {
    setState(() {
      final removed = _stepDrafts.removeAt(index);
      removed.dispose();
    });
  }

  String? _validateNonNegativeInt(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final parsed = int.tryParse(value.trim());
    if (parsed == null || parsed < 0) {
      return AppStrings.invalidNonNegativeInt;
    }
    return null;
  }

  Future<void> _save() async {
    if (_isSaving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSaving = true);
    try {
      final tags = _tagsController.text
          .split(',')
          .map((t) => t.trim())
          .where((t) => t.isNotEmpty)
          .toList();

      final ingredients = <Ingredient>[];
      for (final draft in _ingredientDrafts) {
        final name = draft.nameController.text.trim();
        if (name.isEmpty) continue;
        final amount =
            NumberUtils.parseAmount(draft.amountController.text) ?? 0;
        final group = draft.groupController.text.trim();

        ingredients.add(
          Ingredient(
            group: group.isNotEmpty ? group : null,
            name: name,
            amount: amount,
            unit: draft.unit,
            note: draft.noteController.text.trim(),
            needsFresh: draft.needsFresh,
          ),
        );
      }

      final steps = <RecipeStep>[];
      for (final draft in _stepDrafts) {
        final text = draft.textController.text.trim();
        if (text.isEmpty) continue;
        final timerRaw = draft.timerController.text.trim();
        final timer = timerRaw.isEmpty ? null : int.tryParse(timerRaw);
        steps.add(RecipeStep(text: text, timerMinutes: timer));
      }

      final sourceText = _sourceController.text.trim();
      final recipe = Recipe(
        id: widget.recipeId ?? IdGenerator.nextId(),
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        servings: int.parse(_servingsController.text.trim()),
        prepMinutes: int.tryParse(_prepMinutesController.text.trim()) ?? 0,
        cookMinutes: int.tryParse(_cookMinutesController.text.trim()) ?? 0,
        courses: Set<MealSlot>.from(_selectedCourses),
        tags: tags,
        ingredients: ingredients,
        steps: steps,
        source: sourceText.isEmpty ? null : sourceText,
        cooked: _cooked,
        createdAt: _existingCreatedAt ?? DateTime.now(),
        role: _selectedRole,
        standalone: _standalone,
        prepType: _selectedPrepType,
        shelfLifeDays: int.tryParse(_shelfLifeDaysController.text.trim()),
        mealsPerBatch: int.tryParse(_mealsPerBatchController.text.trim()) ?? 1,
      );

      await ref.read(recipeRepositoryProvider).saveRecipe(recipe);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.recipeSaved)),
      );
      context.pop();
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEditing ? AppStrings.editRecipe : AppStrings.newRecipe,
        ),
        actions: [
          TextButton(
            onPressed: _isSaving ? null : _save,
            child: const Text(AppStrings.save),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextFormField(
                    controller: _titleController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.recipeTitleLabel,
                    ),
                    textCapitalization: TextCapitalization.sentences,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.recipeTitleRequired;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<DishRole>(
                          initialValue: _selectedRole,
                          decoration: const InputDecoration(labelText: 'Role pokrmu'),
                          items: [
                            for (final r in DishRole.values)
                              DropdownMenuItem(value: r, child: Text(r.label)),
                          ],
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedRole = val);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<PrepType>(
                          initialValue: _selectedPrepType,
                          decoration: const InputDecoration(labelText: 'Způsob přípravy'),
                          items: [
                            for (final p in PrepType.values)
                              DropdownMenuItem(value: p, child: Text(p.label)),
                          ],
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedPrepType = val);
                          },
                        ),
                      ),
                    ],
                  ),
                  if (_selectedRole != DishRole.main)
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Lze jíst samostatně jako hlavním chod'),
                      value: _standalone,
                      onChanged: (val) => setState(() => _standalone = val),
                    ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _mealsPerBatchController,
                          decoration: const InputDecoration(
                            labelText: 'Počet jídel z přípravy',
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _shelfLifeDaysController,
                          decoration: const InputDecoration(
                            labelText: 'Vydrží (dny)',
                          ),
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.recipeDescriptionLabel,
                    ),
                    maxLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _servingsController,
                          decoration: const InputDecoration(
                            labelText: AppStrings.recipeServingsLabel,
                          ),
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            final parsed = int.tryParse(value?.trim() ?? '');
                            if (parsed == null || parsed <= 0) {
                              return AppStrings.invalidPositiveInt;
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _prepMinutesController,
                          decoration: const InputDecoration(
                            labelText: AppStrings.recipePrepTimeLabel,
                          ),
                          keyboardType: TextInputType.number,
                          validator: _validateNonNegativeInt,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _cookMinutesController,
                          decoration: const InputDecoration(
                            labelText: AppStrings.recipeCookTimeLabel,
                          ),
                          keyboardType: TextInputType.number,
                          validator: _validateNonNegativeInt,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    AppStrings.recipeCoursesLabel,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final slot in MealSlot.values)
                        FilterChip(
                          label: Text(slot.label),
                          selected: _selectedCourses.contains(slot),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedCourses.add(slot);
                              } else {
                                _selectedCourses.remove(slot);
                              }
                            });
                          },
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _tagsController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.recipeTagsLabel,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _sourceController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.recipeSourceLabel,
                    ),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(AppStrings.recipeCookedLabel),
                    value: _cooked,
                    onChanged: (value) => setState(() => _cooked = value),
                  ),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.ingredientsSection,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      TextButton.icon(
                        onPressed: _addIngredientRow,
                        icon: const Icon(Icons.add),
                        label: const Text(AppStrings.addIngredient),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _ingredientDrafts.length; i++) ...[
                    _IngredientDraftCard(
                      draft: _ingredientDrafts[i],
                      onUnitChanged: (unit) {
                        setState(() => _ingredientDrafts[i].unit = unit);
                      },
                      onFreshChanged: (fresh) {
                        setState(() => _ingredientDrafts[i].needsFresh = fresh);
                      },
                      onDelete: () => _removeIngredientRow(i),
                    ),
                    const SizedBox(height: 8),
                  ],
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        AppStrings.stepsSection,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      TextButton.icon(
                        onPressed: _addStepRow,
                        icon: const Icon(Icons.add),
                        label: const Text(AppStrings.addStep),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  for (var i = 0; i < _stepDrafts.length; i++) ...[
                    _StepDraftCard(
                      index: i,
                      draft: _stepDrafts[i],
                      onDelete: () => _removeStepRow(i),
                    ),
                    const SizedBox(height: 8),
                  ],
                ],
              ),
            ),
    );
  }
}

class _IngredientDraftCard extends StatelessWidget {
  const _IngredientDraftCard({
    required this.draft,
    required this.onUnitChanged,
    required this.onFreshChanged,
    required this.onDelete,
  });

  final _IngredientRowDraft draft;
  final ValueChanged<IngredientUnit> onUnitChanged;
  final ValueChanged<bool> onFreshChanged;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: TextFormField(
                    controller: draft.nameController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.ingredientNameLabel,
                    ),
                    textCapitalization: TextCapitalization.sentences,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: TextFormField(
                    controller: draft.amountController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.ingredientAmountLabel,
                    ),
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: DropdownButtonFormField<IngredientUnit>(
                    initialValue: draft.unit,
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
                    onChanged: (value) {
                      if (value != null) onUnitChanged(value);
                    },
                  ),
                ),
                IconButton(
                  tooltip: AppStrings.delete,
                  icon: const Icon(Icons.delete_outline),
                  onPressed: onDelete,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: draft.groupController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.ingredientGroupLabel,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextFormField(
                    controller: draft.noteController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.ingredientNoteLabel,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: const Text('Jen čerstvé'),
                  selected: draft.needsFresh,
                  onSelected: onFreshChanged,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StepDraftCard extends StatelessWidget {
  const _StepDraftCard({
    required this.index,
    required this.draft,
    required this.onDelete,
  });

  final int index;
  final _StepRowDraft draft;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 12,
              child: Text(
                '${index + 1}',
                style: const TextStyle(fontSize: 12),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                children: [
                  TextFormField(
                    controller: draft.textController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.recipeStepTextLabel,
                    ),
                    maxLines: 2,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: draft.timerController,
                    decoration: const InputDecoration(
                      labelText: AppStrings.stepTimerLabel,
                    ),
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: AppStrings.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
