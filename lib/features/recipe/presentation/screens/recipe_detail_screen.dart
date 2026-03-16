import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/dialog_utils.dart';
import '../../../budget/presentation/providers/budget_providers.dart';
import '../providers/recipe_providers.dart';

class RecipeDetailScreen extends ConsumerWidget {
  final String recipeId;

  const RecipeDetailScreen({super.key, required this.recipeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeAsync = ref.watch(recipeByIdProvider(recipeId));

    return recipeAsync.when(
      data: (recipe) {
        if (recipe == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('레시피 상세')),
            body: const Center(child: Text('레시피를 찾을 수 없습니다.')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(recipe.name),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit_outlined),
                tooltip: '레시피 수정',
                onPressed: () =>
                    context.push('/recipes/${recipe.id}/edit'),
              ),
              if (recipe.isUserCreated)
                IconButton(
                  icon: Icon(Icons.delete_outline,
                      color: Theme.of(context).colorScheme.error),
                  tooltip: '레시피 삭제',
                  onPressed: () async {
                    final confirmed = await showDeleteConfirmDialog(
                      context,
                      title: '레시피 삭제',
                      content: '${recipe.name}을(를) 삭제하시겠습니까?',
                    );
                    if (confirmed && context.mounted) {
                      await ref
                          .read(recipeNotifierProvider.notifier)
                          .deleteRecipe(recipe.id);
                      if (context.mounted) {
                        showSuccessSnackBar(
                            context, '${recipe.name}이(가) 삭제되었습니다.');
                        context.pop();
                      }
                    }
                  },
                ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // 기본 정보
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        children: [
                          Chip(label: Text(recipe.category)),
                          Chip(label: Text(recipe.mealTypeLabel)),
                          Chip(label: Text('${recipe.cookingTimeMinutes}분')),
                          Chip(label: Text('${recipe.servings}인분')),
                        ],
                      ),
                      if (recipe.description.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(recipe.description),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // 재료 목록
              if (recipe.ingredients.isNotEmpty) ...[
                Text('재료', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: recipe.ingredients.map((ing) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Icon(
                                ing.isOptional
                                    ? Icons.radio_button_unchecked
                                    : Icons.radio_button_checked,
                                size: 16,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(ing.ingredientName ?? '-'),
                              ),
                              Text(
                                '${ing.quantity} ${ing.unit}',
                                style: const TextStyle(color: Colors.grey),
                              ),
                              if (ing.isOptional)
                                const Text(
                                  ' (선택)',
                                  style: TextStyle(
                                      color: Colors.grey, fontSize: 11),
                                ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              // 조리법
              if (recipe.instructions.isNotEmpty) ...[
                Text('조리법', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(recipe.instructions),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              // 영양 정보
              if (recipe.nutritionInfo != null) ...[
                Text('영양 정보 (1인분)',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                _NutritionInfoCard(nutritionInfo: recipe.nutritionInfo!),
                const SizedBox(height: 12),
              ],
              // 예상 비용
              Text('예상 비용',
                  style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              _RecipeCostSection(recipeId: recipe.id),
            ],
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, s) => Scaffold(body: Center(child: Text('오류: $e'))),
    );
  }
}

/// 한국인 영양소 섭취기준(2025) 전체 목록을 표시하는 영양 정보 카드.
/// 값이 0인 영양소는 '-'로 표시하고, 카드는 두 섹션(다량/미량)으로 나뉜다.
class _NutritionInfoCard extends StatelessWidget {
  final dynamic nutritionInfo; // NutritionInfo

  const _NutritionInfoCard({required this.nutritionInfo});

  @override
  Widget build(BuildContext context) {
    final n = nutritionInfo;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── 다량 영양소 ─────────────────────────────────────────
            Text('다량 영양소',
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: Colors.grey)),
            const SizedBox(height: 4),
            _NutritionRow('에너지', _fmt(n.calories, 'kcal', decimals: 0)),
            _NutritionRow('탄수화물', _fmt(n.carbohydrates, 'g')),
            _NutritionRow('  당류', _fmt(n.sugar, 'g')),
            _NutritionRow('  식이섬유', _fmt(n.fiber, 'g')),
            _NutritionRow('단백질', _fmt(n.protein, 'g')),
            _NutritionRow('지방', _fmt(n.fat, 'g')),
            _NutritionRow('  포화지방', _fmt(n.saturatedFat, 'g')),
            _NutritionRow('  트랜스지방', _fmt(n.transFat, 'g')),
            _NutritionRow('콜레스테롤', _fmt(n.cholesterol, 'mg')),
            const Divider(height: 20),
            // ── 무기질 ────────────────────────────────────────────
            Text('무기질',
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: Colors.grey)),
            const SizedBox(height: 4),
            _NutritionRow('나트륨', _fmt(n.sodium, 'mg', decimals: 0)),
            _NutritionRow('칼슘', _fmt(n.calcium, 'mg', decimals: 0)),
            _NutritionRow('철', _fmt(n.iron, 'mg')),
            _NutritionRow('칼륨', _fmt(n.potassium, 'mg', decimals: 0)),
            _NutritionRow('아연', _fmt(n.zinc, 'mg')),
            _NutritionRow('인', _fmt(n.phosphorus, 'mg', decimals: 0)),
            const Divider(height: 20),
            // ── 비타민 ────────────────────────────────────────────
            Text('비타민',
                style: Theme.of(context)
                    .textTheme
                    .labelMedium
                    ?.copyWith(color: Colors.grey)),
            const SizedBox(height: 4),
            _NutritionRow('비타민C', _fmt(n.vitaminC, 'mg')),
            _NutritionRow('비타민A', _fmt(n.vitaminA, 'μg RAE')),
            _NutritionRow('비타민D', _fmt(n.vitaminD, 'μg')),
            _NutritionRow('엽산', _fmt(n.folate, 'μg', decimals: 0)),
            _NutritionRow('비타민B12', _fmt(n.vitaminB12, 'μg')),
          ],
        ),
      ),
    );
  }

  /// 값이 0이면 '-' 표시, 그 외 소수점 [decimals]자리로 포맷.
  String _fmt(double value, String unit, {int decimals = 1}) {
    if (value <= 0) return '-';
    return '${value.toStringAsFixed(decimals)} $unit';
  }
}

class _NutritionRow extends StatelessWidget {
  final String label;
  final String value;

  const _NutritionRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                color: label.startsWith('  ')
                    ? Colors.grey.shade600
                    : Colors.grey.shade800,
                fontSize: label.startsWith('  ') ? 13 : 14,
              )),
          Text(value,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: value == '-' ? Colors.grey.shade400 : null,
              )),
        ],
      ),
    );
  }
}

/// Displays the estimated per-serving cost for a recipe using [recipeCostProvider].
class _RecipeCostSection extends ConsumerWidget {
  final String recipeId;

  const _RecipeCostSection({required this.recipeId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final costAsync = ref.watch(recipeCostProvider(recipeId));

    return Card(
      child: costAsync.when(
        data: (cost) {
          final hasItems = cost.items.isNotEmpty;
          return ListTile(
            title: const Text('1인분 예상 비용'),
            trailing: Text(
              hasItems
                  ? '${cost.totalCost.toStringAsFixed(0)}원'
                  : '가격 정보 없음',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: hasItems
                    ? Theme.of(context).colorScheme.primary
                    : Colors.grey,
              ),
            ),
            subtitle: cost.hasEstimated
                ? const Text(
                    '* 일부 재료 가격이 추정값입니다.',
                    style: TextStyle(fontSize: 11, color: Colors.orange),
                  )
                : null,
          );
        },
        loading: () => const ListTile(
          title: Text('1인분 예상 비용'),
          trailing: SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
        error: (e, _) {
          print('[budget/recipeDetail] ${e.runtimeType}: Failed to load recipe cost for $recipeId: $e');
          return const ListTile(
            title: Text('1인분 예상 비용'),
            trailing: Text('계산 오류', style: TextStyle(color: Colors.grey)),
          );
        },
      ),
    );
  }
}
