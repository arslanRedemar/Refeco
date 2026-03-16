import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/dialog_utils.dart';
import '../../../fridge/domain/entities/ingredient.dart';
import '../../../fridge/presentation/providers/fridge_providers.dart';
import '../../../health_profile/presentation/providers/master_data_providers.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/entities/recipe_ingredient.dart';
import '../providers/recipe_providers.dart';

/// 재료 항목 내부 상태 (레시피 추가/수정 화면용)
class _IngredientEntry {
  final String id; // RecipeIngredient ID
  final String ingredientId;
  final String name;
  double quantity;
  String unit;
  bool isOptional;

  _IngredientEntry({
    required this.id,
    required this.ingredientId,
    required this.name,
    required this.quantity,
    required this.unit,
    this.isOptional = false,
  });
}

class AddRecipeScreen extends ConsumerStatefulWidget {
  final String? editRecipeId;

  const AddRecipeScreen({super.key, this.editRecipeId});

  @override
  ConsumerState<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends ConsumerState<AddRecipeScreen> {
  static const _predefinedTags = [
    '저염식',
    '채식',
    '비건',
    '할랄',
    '고단백',
    '저칼로리',
    '저지방',
    '글루텐프리',
  ];

  static const _unitOptions = [
    'g', 'kg', 'ml', 'L',
    '개', '조각', '장', '알',
    '컵', '큰술', '작은술', '꼬집',
    '줄기', '포기', '단', '통',
    '봉지', '팩', '캔',
    '약간',
  ];

  String _validUnit(String unit) =>
      _unitOptions.contains(unit) ? unit : _unitOptions.first;

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _imageUrlController = TextEditingController();
  String _category = '한식';
  List<String> _mealTypes = ['breakfast', 'lunch', 'dinner'];
  int _servings = 2;
  int _cookingTime = 30;
  List<_IngredientEntry> _ingredients = [];
  List<String> _selectedTags = [];
  bool _isLoading = false; // 수정 모드 초기 데이터 로딩

  bool get _isEditMode => widget.editRecipeId != null;

  @override
  void initState() {
    super.initState();
    if (_isEditMode) {
      _loadExistingRecipe();
    }
  }

  Future<void> _loadExistingRecipe() async {
    setState(() => _isLoading = true);
    try {
      final recipe =
          await ref.read(recipeByIdProvider(widget.editRecipeId!).future);
      if (recipe != null && mounted) {
        _nameController.text = recipe.name;
        _descController.text = recipe.description;
        _instructionsController.text = recipe.instructions;
        _imageUrlController.text = recipe.imageUrl ?? '';
        setState(() {
          _category = recipe.category;
          _mealTypes = List.of(recipe.mealTypes);
          _servings = recipe.servings;
          _cookingTime = recipe.cookingTimeMinutes;
          _selectedTags = List.of(recipe.tags);
          _ingredients = recipe.ingredients
              .map((ing) => _IngredientEntry(
                    id: ing.id,
                    ingredientId: ing.ingredientId,
                    name: ing.ingredientName ?? '',
                    quantity: ing.quantity,
                    unit: ing.unit,
                    isOptional: ing.isOptional,
                  ))
              .toList();
        });
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    _instructionsController.dispose();
    _imageUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(_isEditMode ? '레시피 수정' : '레시피 추가')),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_isEditMode ? '레시피 수정' : '레시피 추가')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: '레시피 이름 *'),
              validator: (v) =>
                  (v == null || v.isEmpty) ? '이름을 입력하세요' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descController,
              decoration: const InputDecoration(labelText: '설명'),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ref.watch(recipeCategoriesProvider).when(
                        data: (cats) => DropdownButtonFormField<String>(
                          value: cats.contains(_category)
                              ? _category
                              : cats.firstOrNull ?? _category,
                          decoration:
                              const InputDecoration(labelText: '카테고리'),
                          items: cats
                              .map((c) => DropdownMenuItem(
                                  value: c, child: Text(c)))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _category = v!),
                        ),
                        loading: () => DropdownButtonFormField<String>(
                          value: _category,
                          decoration:
                              const InputDecoration(labelText: '카테고리'),
                          items: ['한식', '양식', '중식', '일식', '기타']
                              .map((c) => DropdownMenuItem(
                                  value: c, child: Text(c)))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _category = v!),
                        ),
                        error: (_, __) => DropdownButtonFormField<String>(
                          value: _category,
                          decoration:
                              const InputDecoration(labelText: '카테고리'),
                          items: ['한식', '양식', '중식', '일식', '기타']
                              .map((c) => DropdownMenuItem(
                                  value: c, child: Text(c)))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _category = v!),
                        ),
                      ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('끼니',
                          style: Theme.of(context).textTheme.labelMedium),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        children: [
                          for (final entry in const {
                            'breakfast': '아침',
                            'lunch': '점심',
                            'dinner': '저녁',
                            'snack': '간식',
                          }.entries)
                            FilterChip(
                              label: Text(entry.value),
                              selected: _mealTypes.contains(entry.key),
                              onSelected: (on) => setState(() {
                                if (on) {
                                  _mealTypes = [..._mealTypes, entry.key];
                                } else {
                                  _mealTypes = _mealTypes
                                      .where((t) => t != entry.key)
                                      .toList();
                                }
                              }),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    initialValue: _servings.toString(),
                    decoration: const InputDecoration(
                        labelText: '인분', suffixText: '인분'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) =>
                        _servings = int.tryParse(v) ?? _servings,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextFormField(
                    initialValue: _cookingTime.toString(),
                    decoration: const InputDecoration(
                        labelText: '조리 시간', suffixText: '분'),
                    keyboardType: TextInputType.number,
                    onChanged: (v) =>
                        _cookingTime = int.tryParse(v) ?? _cookingTime,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // ── 재료 섹션 ─────────────────────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('재료',
                    style: Theme.of(context).textTheme.titleMedium),
                TextButton.icon(
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('재료 추가'),
                  onPressed: _showIngredientPicker,
                ),
              ],
            ),
            if (_ingredients.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text('재료를 추가하세요.',
                    style: TextStyle(color: Colors.grey.shade500)),
              )
            else
              ..._ingredients.asMap().entries.map((entry) {
                final idx = entry.key;
                final ing = entry.value;
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 8),
                    child: Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ing.name,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w500)),
                              Row(
                                children: [
                                  SizedBox(
                                    width: 60,
                                    child: TextFormField(
                                      initialValue:
                                          ing.quantity.toString(),
                                      decoration: const InputDecoration(
                                        isDense: true,
                                        contentPadding:
                                            EdgeInsets.symmetric(
                                                vertical: 4),
                                      ),
                                      keyboardType: TextInputType.number,
                                      style:
                                          const TextStyle(fontSize: 13),
                                      onChanged: (v) {
                                        final d = double.tryParse(v);
                                        if (d != null) {
                                          setState(() => _ingredients[idx]
                                              .quantity = d);
                                        }
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: DropdownButtonFormField<String>(
                                      value: _validUnit(ing.unit),
                                      decoration: const InputDecoration(
                                        isDense: true,
                                        contentPadding:
                                            EdgeInsets.symmetric(
                                                vertical: 4),
                                      ),
                                      style:
                                          const TextStyle(fontSize: 13),
                                      items: _unitOptions
                                          .map((u) => DropdownMenuItem(
                                              value: u, child: Text(u)))
                                          .toList(),
                                      onChanged: (v) => setState(
                                          () => _ingredients[idx].unit =
                                              v!),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Tooltip(
                              message: ing.isOptional ? '선택 재료' : '필수 재료',
                              child: IconButton(
                                icon: Icon(
                                  ing.isOptional
                                      ? Icons.radio_button_unchecked
                                      : Icons.radio_button_checked,
                                  size: 18,
                                  color: ing.isOptional
                                      ? Colors.grey
                                      : Theme.of(context)
                                          .colorScheme
                                          .primary,
                                ),
                                onPressed: () => setState(() =>
                                    _ingredients[idx].isOptional =
                                        !ing.isOptional),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              color: Colors.red.shade300,
                              onPressed: () => setState(
                                  () => _ingredients.removeAt(idx)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),

            const SizedBox(height: 24),

            // ── 태그 섹션 ─────────────────────────────────────────
            Text('태그', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: _predefinedTags.map((tag) {
                final selected = _selectedTags.contains(tag);
                return FilterChip(
                  label: Text(tag),
                  selected: selected,
                  onSelected: (on) => setState(() {
                    if (on) {
                      _selectedTags = [..._selectedTags, tag];
                    } else {
                      _selectedTags =
                          _selectedTags.where((t) => t != tag).toList();
                    }
                  }),
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            TextFormField(
              controller: _instructionsController,
              decoration: const InputDecoration(labelText: '조리법'),
              maxLines: 6,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _imageUrlController,
              decoration: const InputDecoration(
                labelText: '이미지 URL (선택)',
                hintText: 'https://example.com/image.jpg',
                prefixIcon: Icon(Icons.link),
              ),
              keyboardType: TextInputType.url,
              validator: (v) {
                if (v == null || v.isEmpty) return null;
                final uri = Uri.tryParse(v);
                if (uri == null ||
                    !uri.hasAbsolutePath ||
                    !v.startsWith('http')) {
                  return '유효한 URL을 입력하세요 (http:// 또는 https://)';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),
            FilledButton(
              onPressed: _save,
              child: Text(_isEditMode ? '수정 저장' : '저장'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showIngredientPicker() async {
    final ingredients =
        await ref.read(allIngredientsProvider.future);
    if (!mounted) return;

    String searchQuery = '';
    Ingredient? selected;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final filtered = searchQuery.isEmpty
                ? ingredients
                : ingredients
                    .where((i) => i.name
                        .toLowerCase()
                        .contains(searchQuery.toLowerCase()))
                    .toList();

            return DraggableScrollableSheet(
              expand: false,
              initialChildSize: 0.6,
              maxChildSize: 0.9,
              builder: (_, scrollCtrl) => Padding(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(ctx).viewInsets.bottom,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: '재료 검색',
                          prefixIcon: Icon(Icons.search),
                          isDense: true,
                        ),
                        onChanged: (v) =>
                            setModalState(() => searchQuery = v),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ListView.builder(
                        controller: scrollCtrl,
                        itemCount: filtered.length,
                        itemBuilder: (_, i) {
                          final ing = filtered[i];
                          return ListTile(
                            title: Text(ing.name),
                            subtitle: Text(ing.category),
                            trailing: Text(ing.unit,
                                style: const TextStyle(
                                    color: Colors.grey)),
                            onTap: () {
                              selected = ing;
                              Navigator.pop(ctx);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (selected == null || !mounted) return;
    final ing = selected!;

    // 수량/단위 입력 다이얼로그
    double qty = 1;
    String unit = _validUnit(ing.unit);
    final qtyController = TextEditingController(text: '1');

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('${ing.name} 수량 입력'),
          content: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: qtyController,
                  decoration: const InputDecoration(labelText: '수량'),
                  keyboardType: TextInputType.number,
                  onChanged: (v) => qty = double.tryParse(v) ?? qty,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: unit,
                  decoration: const InputDecoration(labelText: '단위'),
                  items: _unitOptions
                      .map((u) =>
                          DropdownMenuItem(value: u, child: Text(u)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => unit = v);
                  },
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('취소'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('추가'),
            ),
          ],
        ),
      ),
    );

    qtyController.dispose();

    if (confirmed == true && mounted) {
      setState(() {
        _ingredients.add(_IngredientEntry(
          id: const Uuid().v4(),
          ingredientId: ing.id,
          name: ing.name,
          quantity: qty,
          unit: unit,
        ));
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final rawImageUrl = _imageUrlController.text.trim();
    final recipeId =
        _isEditMode ? widget.editRecipeId! : const Uuid().v4();

    final ingredients = _ingredients
        .map((e) => RecipeIngredient(
              id: e.id,
              recipeId: recipeId,
              ingredientId: e.ingredientId,
              quantity: e.quantity,
              unit: e.unit,
              isOptional: e.isOptional,
              ingredientName: e.name,
            ))
        .toList();

    final recipe = Recipe(
      id: recipeId,
      name: _nameController.text.trim(),
      description: _descController.text.trim(),
      category: _category,
      mealTypes: _mealTypes.isEmpty ? ['dinner'] : _mealTypes,
      servings: _servings,
      cookingTimeMinutes: _cookingTime,
      instructions: _instructionsController.text.trim(),
      tags: _selectedTags,
      imageUrl: rawImageUrl.isEmpty ? null : rawImageUrl,
      isUserCreated: true,
      createdAt: now,
      ingredients: ingredients,
    );

    if (_isEditMode) {
      await ref
          .read(recipeNotifierProvider.notifier)
          .updateRecipe(recipe);
      if (mounted) {
        showSuccessSnackBar(context, '레시피가 수정되었습니다.');
        context.pop();
      }
    } else {
      await ref.read(recipeNotifierProvider.notifier).addRecipe(recipe);
      if (mounted) {
        showSuccessSnackBar(context, '레시피가 추가되었습니다.');
        context.pop();
      }
    }
  }
}
