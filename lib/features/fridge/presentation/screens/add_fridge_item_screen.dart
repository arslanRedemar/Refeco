import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/utils/dialog_utils.dart';
import '../../../budget/presentation/providers/budget_providers.dart';
import '../../../health_profile/presentation/providers/master_data_providers.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';
import '../../domain/entities/fridge_item.dart';
import '../../domain/entities/fridge_leftover.dart';
import '../../domain/entities/ingredient.dart';
import '../providers/fridge_providers.dart';

/// budgetToGrams에서 처리하는 표준 단위 목록.
/// 단위 드롭다운에 표시되는 전체 선택지.
const _kStandardUnits = [
  // 계량
  'g', 'ml', 'kg',
  // 조리 계량
  '큰술', '작은술', '컵', '공기', '잔', '꼬집',
  // 범용 개수
  '개', '인분', '그릇', '모',
  // 식품 전용 단위
  '장', '봉지', '팩', '캔',
  '줌', '단', '다발', '포기', '송이', '조각', '마리',
  '주먹', '줄기', '뿌리', '줄', '통',
];

class AddFridgeItemScreen extends ConsumerStatefulWidget {
  const AddFridgeItemScreen({super.key});

  @override
  ConsumerState<AddFridgeItemScreen> createState() =>
      _AddFridgeItemScreenState();
}

class _AddFridgeItemScreenState extends ConsumerState<AddFridgeItemScreen> {
  // 탭: 'ingredient' | 'leftover'
  String _activeTab = 'ingredient';

  // ── 재료 탭 상태 ──────────────────────────────────────────────────────────
  final _ingredientFormKey = GlobalKey<FormState>();
  Ingredient? _selectedIngredient;
  final _quantityController = TextEditingController(text: '1');
  String _unit = 'g';
  String _storageLocation = 'refrigerator';
  DateTime? _expirationDate;
  final _ingredientScrollController = ScrollController();

  // ── 남은음식·반찬 탭 상태 ─────────────────────────────────────────────────
  final _leftoverFormKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _leftoverQuantityController = TextEditingController(text: '1');
  String _leftoverUnit = '인분';
  String _leftoverStorageLocation = 'refrigerator';
  DateTime? _leftoverExpirationDate;
  final _notesController = TextEditingController();

  // 레시피 연결 (필수)
  String? _linkedRecipeId;
  String? _linkedRecipeName;
  final _recipeSearchController = TextEditingController();
  String _recipeSearchQuery = '';

  @override
  void dispose() {
    _quantityController.dispose();
    _nameController.dispose();
    _leftoverQuantityController.dispose();
    _notesController.dispose();
    _recipeSearchController.dispose();
    _ingredientScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_activeTab == 'ingredient' ? '재료 추가' : '남은음식·반찬 추가'),
      ),
      body: Column(
        children: [
          // ── 탭 선택 ──────────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(
                  value: 'ingredient',
                  label: Text('재료'),
                  icon: Icon(Icons.shopping_basket_outlined),
                ),
                ButtonSegment(
                  value: 'leftover',
                  label: Text('남은음식·반찬'),
                  icon: Icon(Icons.rice_bowl_outlined),
                ),
              ],
              selected: {_activeTab},
              onSelectionChanged: (s) =>
                  setState(() => _activeTab = s.first),
            ),
          ),
          const SizedBox(height: 4),
          // ── 폼 본문 ──────────────────────────────────────────────────────
          Expanded(
            child: _activeTab == 'ingredient'
                ? _buildIngredientForm()
                : _buildLeftoverForm(),
          ),
        ],
      ),
    );
  }

  // ── 재료 폼 ────────────────────────────────────────────────────────────────

  /// 선택된 재료의 gramsPerUnit 키 + 기본 단위 + 계량 단위로 단위 목록을 구성한다.
  ///
  /// 우선순위:
  ///   1. 재료 기본 단위 (첫 번째 위치)
  ///   2. gramsPerUnit 맵의 키 (재료별 유효 단위)
  ///   3. 기본 계량 단위 (g, ml, 큰술, 작은술, 컵) — 항상 포함
  List<String> _computeIngredientUnits(
      Map<String, Map<String, double>> gramsMap) {
    const baseUnits = ['g', 'ml', '큰술', '작은술', '컵'];

    if (_selectedIngredient == null) return [...baseUnits];

    final defaultUnit = _selectedIngredient!.unit.isNotEmpty
        ? _selectedIngredient!.unit
        : 'g';
    final gpuKeys =
        gramsMap[_selectedIngredient!.name]?.keys.toList() ?? [];

    // 기본 단위 먼저, 이후 gramsPerUnit 키, 마지막에 baseUnits (중복 제거)
    final seen = <String>{};
    final result = <String>[];
    for (final u in [defaultUnit, ...gpuKeys, ...baseUnits]) {
      if (seen.add(u)) result.add(u);
    }
    return result;
  }

  Widget _buildIngredientForm() {
    final pageState = ref.watch(ingredientPageNotifierProvider);
    final gramsMapAsync = ref.watch(ingredientGramsPerUnitMapProvider);

    final unitList = gramsMapAsync.maybeWhen(
      data: _computeIngredientUnits,
      orElse: () {
        final base = ['g', 'ml', '큰술', '작은술', '컵'];
        if (!base.contains(_unit)) return [_unit, ...base];
        return base;
      },
    );

    return Form(
      key: _ingredientFormKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: const InputDecoration(
              labelText: '재료 검색',
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (v) {
              ref
                  .read(ingredientPageNotifierProvider.notifier)
                  .updateSearchFilter(v);
            },
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 200,
            child: NotificationListener<ScrollEndNotification>(
              onNotification: (n) {
                if (n.metrics.extentAfter < 80) {
                  ref
                      .read(ingredientPageNotifierProvider.notifier)
                      .loadMore();
                }
                return false;
              },
              child: ListView.builder(
                controller: _ingredientScrollController,
                itemCount: pageState.ingredients.length +
                    (pageState.isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == pageState.ingredients.length) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Center(
                          child: SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )),
                    );
                  }
                  final ingredient = pageState.ingredients[index];
                  final isSelected =
                      _selectedIngredient?.id == ingredient.id;
                  return ListTile(
                    dense: true,
                    selected: isSelected,
                    selectedTileColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    title: Text(ingredient.name),
                    subtitle: Text(ingredient.category),
                    onTap: () => setState(() {
                      _selectedIngredient = ingredient;
                      _unit = ingredient.unit.isNotEmpty
                          ? ingredient.unit
                          : 'g';
                    }),
                  );
                },
              ),
            ),
          ),
          const Divider(height: 24),
          TextFormField(
            controller: _quantityController,
            decoration: InputDecoration(
              labelText: '수량',
              suffixText: _unit,
            ),
            keyboardType: TextInputType.number,
            validator: (v) {
              if (v == null || v.isEmpty) return '수량을 입력하세요';
              if (double.tryParse(v) == null) return '숫자를 입력하세요';
              return null;
            },
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: unitList.contains(_unit) ? _unit : unitList.first,
            decoration: const InputDecoration(labelText: '단위'),
            items: unitList
                .map((u) => DropdownMenuItem(value: u, child: Text(u)))
                .toList(),
            onChanged: (v) => setState(() => _unit = v!),
          ),
          const SizedBox(height: 16),
          ref.watch(storageLocationsProvider).when(
                data: (locations) {
                  final value = locations
                          .any((l) => l.key == _storageLocation)
                      ? _storageLocation
                      : (locations.isNotEmpty
                          ? locations.first.key
                          : _storageLocation);
                  return DropdownButtonFormField<String>(
                    value: value,
                    decoration: const InputDecoration(labelText: '보관 위치'),
                    items: locations
                        .map((l) => DropdownMenuItem(
                            value: l.key, child: Text(l.nameKo)))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => _storageLocation = v!),
                  );
                },
                loading: () => _fallbackStorageDropdown(
                    _storageLocation,
                    (v) => setState(() => _storageLocation = v!)),
                error: (_, __) => _fallbackStorageDropdown(
                    _storageLocation,
                    (v) => setState(() => _storageLocation = v!)),
              ),
          const SizedBox(height: 16),
          _ExpirationDateTile(
            date: _expirationDate,
            onClear: () => setState(() => _expirationDate = null),
            onPick: () => _pickDate((d) => _expirationDate = d),
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed:
                _selectedIngredient == null ? null : _saveIngredient,
            child: const Text('추가'),
          ),
        ],
      ),
    );
  }

  // ── 남은음식·반찬 폼 ───────────────────────────────────────────────────────

  Widget _buildLeftoverForm() {
    return Form(
      key: _leftoverFormKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 이름 (필수)
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: '이름 *',
              hintText: '예: 김치찌개, 제육볶음, 깍두기',
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return '이름을 입력하세요';
              return null;
            },
          ),
          const SizedBox(height: 16),
          // 수량 + 단위
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: _leftoverQuantityController,
                  decoration: const InputDecoration(labelText: '수량 *'),
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v == null || v.isEmpty) return '수량을 입력하세요';
                    if (double.tryParse(v) == null) return '숫자를 입력하세요';
                    return null;
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 3,
                child: DropdownButtonFormField<String>(
                  value: _leftoverUnit,
                  decoration: const InputDecoration(labelText: '단위'),
                  items: _kStandardUnits
                      .map((u) =>
                          DropdownMenuItem(value: u, child: Text(u)))
                      .toList(),
                  onChanged: (v) =>
                      setState(() => _leftoverUnit = v!),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // 보관 위치
          ref.watch(storageLocationsProvider).when(
                data: (locations) {
                  final value = locations
                          .any((l) => l.key == _leftoverStorageLocation)
                      ? _leftoverStorageLocation
                      : (locations.isNotEmpty
                          ? locations.first.key
                          : _leftoverStorageLocation);
                  return DropdownButtonFormField<String>(
                    value: value,
                    decoration: const InputDecoration(labelText: '보관 위치'),
                    items: locations
                        .map((l) => DropdownMenuItem(
                            value: l.key, child: Text(l.nameKo)))
                        .toList(),
                    onChanged: (v) =>
                        setState(() => _leftoverStorageLocation = v!),
                  );
                },
                loading: () => _fallbackStorageDropdown(
                    _leftoverStorageLocation,
                    (v) => setState(
                        () => _leftoverStorageLocation = v!)),
                error: (_, __) => _fallbackStorageDropdown(
                    _leftoverStorageLocation,
                    (v) => setState(
                        () => _leftoverStorageLocation = v!)),
              ),
          const SizedBox(height: 16),
          // 유통기한 (선택)
          _ExpirationDateTile(
            date: _leftoverExpirationDate,
            onClear: () =>
                setState(() => _leftoverExpirationDate = null),
            onPick: () =>
                _pickDate((d) => _leftoverExpirationDate = d),
          ),
          const Divider(height: 32),
          // 레시피 연결 (필수)
          if (_linkedRecipeId != null)
            _LinkedRecipeChip(
              name: _linkedRecipeName ?? '',
              onClear: () => setState(() {
                _linkedRecipeId = null;
                _linkedRecipeName = null;
                _recipeSearchController.clear();
                _recipeSearchQuery = '';
              }),
            )
          else ...[
            TextField(
              controller: _recipeSearchController,
              decoration: InputDecoration(
                labelText: '레시피 연결 *',
                hintText: '레시피 이름 검색...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _recipeSearchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() {
                          _recipeSearchController.clear();
                          _recipeSearchQuery = '';
                        }),
                      )
                    : null,
              ),
              onChanged: (v) =>
                  setState(() => _recipeSearchQuery = v),
            ),
            if (_recipeSearchQuery.isNotEmpty)
              ref.watch(recipeSearchProvider(_recipeSearchQuery)).when(
                data: (recipes) {
                  if (recipes.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Text(
                        '검색 결과 없음',
                        style: TextStyle(color: Colors.grey),
                      ),
                    );
                  }
                  return Container(
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context)
                            .colorScheme
                            .outlineVariant,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: recipes
                          .map((r) => InkWell(
                                borderRadius:
                                    BorderRadius.circular(8),
                                onTap: () => setState(() {
                                  _linkedRecipeId = r.id;
                                  _linkedRecipeName = r.name;
                                  _recipeSearchController
                                      .clear();
                                  _recipeSearchQuery = '';
                                }),
                                child: Padding(
                                  padding: const EdgeInsets
                                      .symmetric(
                                    horizontal: 12,
                                    vertical: 10,
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.restaurant_menu,
                                        size: 16,
                                        color: Colors.grey,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(r.name),
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                          .toList(),
                    ),
                  );
                },
                loading: () => const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child: LinearProgressIndicator(),
                ),
                error: (_, __) => const SizedBox.shrink(),
              ),
          ],
          const SizedBox(height: 16),
          // 메모
          TextFormField(
            controller: _notesController,
            decoration: const InputDecoration(
              labelText: '메모 (선택)',
            ),
            maxLines: 2,
          ),
          const SizedBox(height: 32),
          FilledButton(
            onPressed: _saveLeftover,
            child: const Text('추가'),
          ),
        ],
      ),
    );
  }

  // ── 공용 헬퍼 ─────────────────────────────────────────────────────────────

  Widget _fallbackStorageDropdown(
      String value, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: const InputDecoration(labelText: '보관 위치'),
      items: const [
        DropdownMenuItem(value: 'refrigerator', child: Text('냉장')),
        DropdownMenuItem(value: 'freezer', child: Text('냉동')),
        DropdownMenuItem(value: 'room_temp', child: Text('실온')),
      ],
      onChanged: onChanged,
    );
  }

  Future<void> _pickDate(void Function(DateTime) onPicked) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 7)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 3)),
    );
    if (picked != null) setState(() => onPicked(picked));
  }

  Future<void> _saveIngredient() async {
    if (!_ingredientFormKey.currentState!.validate()) return;
    if (_selectedIngredient == null) return;

    final now = DateTime.now();
    final item = FridgeItem(
      id: const Uuid().v4(),
      ingredientId: _selectedIngredient!.id,
      quantity: double.parse(_quantityController.text),
      unit: _unit,
      expirationDate: _expirationDate,
      storageLocation: _storageLocation,
      addedAt: now,
      updatedAt: now,
    );

    await ref.read(fridgeNotifierProvider.notifier).addItem(item);
    if (mounted) {
      showSuccessSnackBar(
          context, '${_selectedIngredient!.name}이(가) 추가되었습니다.');
      context.pop();
    }
  }

  Future<void> _saveLeftover() async {
    if (!_leftoverFormKey.currentState!.validate()) return;

    // 레시피 연결 필수 확인
    if (_linkedRecipeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('레시피를 연결해주세요. 레시피 이름으로 검색하세요.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final now = DateTime.now();
    final leftover = FridgeLeftover(
      id: const Uuid().v4(),
      name: _nameController.text.trim(),
      quantity: double.tryParse(_leftoverQuantityController.text) ?? 1,
      unit: _leftoverUnit,
      expirationDate: _leftoverExpirationDate,
      storageLocation: _leftoverStorageLocation,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      linkedRecipeId: _linkedRecipeId,
      addedAt: now,
      updatedAt: now,
    );

    await ref.read(fridgeNotifierProvider.notifier).addLeftover(leftover);
    if (mounted) {
      showSuccessSnackBar(
          context, '${leftover.name}이(가) 추가되었습니다.');
      context.pop();
    }
  }
}

// ── 공용 위젯 ─────────────────────────────────────────────────────────────────

/// 선택된 연결 레시피를 칩 형태로 표시. 우측 X 버튼으로 해제 가능.
class _LinkedRecipeChip extends StatelessWidget {
  final String name;
  final VoidCallback onClear;

  const _LinkedRecipeChip({required this.name, required this.onClear});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return InputDecorator(
      decoration: const InputDecoration(labelText: '레시피 연결 *'),
      child: Row(
        children: [
          const Icon(Icons.restaurant_menu, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              name,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: cs.primary, fontWeight: FontWeight.w500),
            ),
          ),
          GestureDetector(
            onTap: onClear,
            child: Icon(Icons.close, size: 18, color: cs.secondary),
          ),
        ],
      ),
    );
  }
}

class _ExpirationDateTile extends StatelessWidget {
  final DateTime? date;
  final VoidCallback onClear;
  final VoidCallback onPick;

  const _ExpirationDateTile({
    required this.date,
    required this.onClear,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        date == null
            ? '유통기한 설정 (선택)'
            : '유통기한: ${date!.year}.${date!.month.toString().padLeft(2, '0')}.${date!.day.toString().padLeft(2, '0')}',
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (date != null)
            IconButton(
              icon: const Icon(Icons.clear),
              onPressed: onClear,
            ),
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: onPick,
          ),
        ],
      ),
    );
  }
}
