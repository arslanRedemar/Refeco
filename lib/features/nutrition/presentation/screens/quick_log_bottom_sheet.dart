import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../recipe/domain/entities/recipe.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';
import '../../domain/usecases/manual_log_consumption_usecase.dart';
import '../providers/consumption_log_providers.dart';

/// A DraggableScrollableSheet that lets the user record a manual consumption
/// log for any food item.
///
/// Supports two entry modes:
///   1. Recipe search — selects an existing recipe and auto-fills nutrition.
///   2. Direct input  — the user types a food name and (optional) calorie count.
///
/// On save, calls [ConsumptionLogNotifier.manualLog] and shows a success
/// SnackBar before closing.
class QuickLogBottomSheet extends ConsumerStatefulWidget {
  /// Pre-selected date; defaults to today.
  final DateTime? initialDate;

  /// Pre-selected meal type; defaults to 'breakfast'.
  final String? initialMealType;

  const QuickLogBottomSheet({
    super.key,
    this.initialDate,
    this.initialMealType,
  });

  @override
  ConsumerState<QuickLogBottomSheet> createState() =>
      _QuickLogBottomSheetState();
}

class _QuickLogBottomSheetState extends ConsumerState<QuickLogBottomSheet> {
  late DateTime _selectedDate;
  late String _selectedMealType;

  /// Currently chosen recipe (null = direct input mode).
  Recipe? _selectedRecipe;

  /// Direct-input food name controller.
  final _nameController = TextEditingController();

  /// Direct-input calorie controller.
  final _calController = TextEditingController();

  /// Servings counter (supports 0.5 increments).
  double _servings = 1.0;

  /// Whether a save is in progress.
  bool _saving = false;

  // _searchQuery is used inside _RecipePickerSheet which has its own field.

  static const _mealTypes = [
    ('breakfast', '아침'),
    ('lunch', '점심'),
    ('dinner', '저녁'),
    ('snack', '간식'),
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate =
        widget.initialDate ?? DateTime(now.year, now.month, now.day);
    _selectedMealType = widget.initialMealType ?? 'breakfast';
  }

  @override
  void dispose() {
    _nameController.dispose();
    _calController.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  bool get _isRecipeMode => _selectedRecipe != null;

  String get _effectiveName =>
      _isRecipeMode ? _selectedRecipe!.name : _nameController.text.trim();

  bool get _canSave {
    if (_saving) return false;
    if (_isRecipeMode) return true;
    return _nameController.text.trim().isNotEmpty;
  }

  void _incrementServings() {
    setState(() => _servings = (_servings + 0.5).clamp(0.5, 20.0));
  }

  void _decrementServings() {
    setState(() => _servings = (_servings - 0.5).clamp(0.5, 20.0));
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  // ---------------------------------------------------------------------------
  // Save
  // ---------------------------------------------------------------------------

  Future<void> _save() async {
    if (!_canSave) return;

    setState(() => _saving = true);
    try {
      final manualCal = double.tryParse(_calController.text.trim());
      final params = ManualLogParams(
        date: _selectedDate,
        mealType: _selectedMealType,
        recipeName: _effectiveName,
        servings: _servings,
        recipeId: _selectedRecipe?.id,
        nutritionInfo: _selectedRecipe?.nutritionInfo,
        manualCalories: _isRecipeMode ? null : manualCal,
      );

      await ref
          .read(consumptionLogNotifierProvider.notifier)
          .manualLog(params);

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('섭취가 기록되었습니다')),
        );
        print('[consumption-log/quick-log] Manual log saved: '
            '"$_effectiveName" mealType=$_selectedMealType '
            'servings=$_servings date=${_selectedDate.toIso8601String().substring(0, 10)}');
      }
    } catch (e) {
      print('[consumption-log/quick-log] ${e.runtimeType}: Save failed: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  // ---------------------------------------------------------------------------
  // Recipe search sheet
  // ---------------------------------------------------------------------------

  void _openRecipeSearch() {
    showModalBottomSheet<Recipe?>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _RecipePickerSheet(
        onSelected: (recipe) {
          setState(() {
            _selectedRecipe = recipe;
            _nameController.clear();
            _calController.clear();
          });
        },
      ),
    );
  }

  void _clearRecipe() {
    setState(() {
      _selectedRecipe = null;
    });
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            // Drag handle
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    '식사 기록하기',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            const Divider(),
            // Scrollable body
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                children: [
                  // --- Date row ---
                  _SectionLabel(label: '날짜'),
                  const SizedBox(height: 6),
                  _DateRow(
                    date: _selectedDate,
                    onTap: _pickDate,
                  ),
                  const SizedBox(height: 16),

                  // --- Meal type chips ---
                  _SectionLabel(label: '식사'),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    children: _mealTypes.map((pair) {
                      final (key, label) = pair;
                      return ChoiceChip(
                        label: Text(label),
                        selected: _selectedMealType == key,
                        onSelected: (_) =>
                            setState(() => _selectedMealType = key),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),

                  // --- Recipe search row ---
                  _SectionLabel(label: '레시피 검색'),
                  const SizedBox(height: 6),
                  if (_isRecipeMode)
                    _SelectedRecipeTile(
                      recipe: _selectedRecipe!,
                      onClear: _clearRecipe,
                    )
                  else
                    OutlinedButton.icon(
                      icon: const Icon(Icons.search, size: 18),
                      label: const Text('레시피 이름으로 검색...'),
                      onPressed: _openRecipeSearch,
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        alignment: Alignment.centerLeft,
                      ),
                    ),
                  const SizedBox(height: 20),

                  // --- Direct input section (hidden when recipe selected) ---
                  if (!_isRecipeMode) ...[
                    _SectionLabel(label: '또는 직접 입력'),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: '음식 이름을 입력하세요',
                        labelText: '음식명',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _calController,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true),
                      decoration: const InputDecoration(
                        hintText: '0',
                        labelText: '칼로리 (kcal)',
                        suffixText: 'kcal',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // --- Servings stepper ---
                  _SectionLabel(label: '인분'),
                  const SizedBox(height: 6),
                  _ServingsStepper(
                    value: _servings,
                    onDecrement: _decrementServings,
                    onIncrement: _incrementServings,
                  ),
                  const SizedBox(height: 32),

                  // --- Save button ---
                  FilledButton(
                    onPressed: _canSave ? _save : null,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                    child: _saving
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('기록 저장'),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Supporting widgets
// ---------------------------------------------------------------------------

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: AppColors.secondary,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
    );
  }
}

class _DateRow extends StatelessWidget {
  final DateTime date;
  final VoidCallback onTap;
  const _DateRow({required this.date, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final weekdays = ['월', '화', '수', '목', '금', '토', '일'];
    final label =
        '${date.month}월 ${date.day}일 (${weekdays[date.weekday - 1]})';
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(
              color: Theme.of(context).colorScheme.outline),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Text(label,
                style: Theme.of(context).textTheme.bodyMedium),
            const Spacer(),
            Text(
              '변경',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SelectedRecipeTile extends StatelessWidget {
  final Recipe recipe;
  final VoidCallback onClear;
  const _SelectedRecipeTile(
      {required this.recipe, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final cal = recipe.nutritionInfo?.calories;
    return Card(
      child: ListTile(
        title: Text(recipe.name),
        subtitle: Text(
          [
            recipe.category,
            if (cal != null)
              '${cal.toStringAsFixed(0)} kcal / 인분',
          ].join(' · '),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.close),
          tooltip: '선택 해제',
          onPressed: onClear,
        ),
      ),
    );
  }
}

class _ServingsStepper extends StatelessWidget {
  final double value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;
  const _ServingsStepper({
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton.outlined(
          icon: const Icon(Icons.remove),
          onPressed: value > 0.5 ? onDecrement : null,
          tooltip: '줄이기',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            '${value % 1 == 0 ? value.toInt() : value} 인분',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        IconButton.outlined(
          icon: const Icon(Icons.add),
          onPressed: value < 20.0 ? onIncrement : null,
          tooltip: '늘리기',
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// _RecipePickerSheet — inline recipe search for QuickLogBottomSheet
// ---------------------------------------------------------------------------

class _RecipePickerSheet extends ConsumerStatefulWidget {
  final ValueChanged<Recipe> onSelected;
  const _RecipePickerSheet({required this.onSelected});

  @override
  ConsumerState<_RecipePickerSheet> createState() =>
      _RecipePickerSheetState();
}

class _RecipePickerSheetState extends ConsumerState<_RecipePickerSheet> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipesProvider);

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(16, 0, 8, 0),
              child: Row(
                children: [
                  Text('레시피 선택',
                      style:
                          Theme.of(context).textTheme.titleMedium),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: TextField(
                controller: _controller,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: '레시피 이름으로 검색...',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) => setState(() => _query = v.trim()),
              ),
            ),
            Expanded(
              child: recipesAsync.when(
                loading: () =>
                    const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('오류: $e')),
                data: (recipes) {
                  final filtered = _query.isEmpty
                      ? recipes
                      : recipes
                          .where((r) => r.name
                              .toLowerCase()
                              .contains(_query.toLowerCase()))
                          .toList();
                  if (filtered.isEmpty) {
                    return const Center(child: Text('검색 결과가 없습니다.'));
                  }
                  return ListView.builder(
                    controller: scrollController,
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final recipe = filtered[i];
                      final cal = recipe.nutritionInfo?.calories;
                      return ListTile(
                        title: Text(recipe.name),
                        subtitle: Text(
                          [
                            recipe.category,
                            if (cal != null)
                              '${cal.toStringAsFixed(0)} kcal',
                          ].join(' · '),
                        ),
                        onTap: () {
                          Navigator.of(context).pop();
                          widget.onSelected(recipe);
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
