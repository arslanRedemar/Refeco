import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../health_profile/presentation/providers/health_profile_providers.dart';
import '../providers/recipe_providers.dart';

class RecipeRecommendationScreen extends ConsumerStatefulWidget {
  const RecipeRecommendationScreen({super.key});

  @override
  ConsumerState<RecipeRecommendationScreen> createState() =>
      _RecipeRecommendationScreenState();
}

class _RecipeRecommendationScreenState
    extends ConsumerState<RecipeRecommendationScreen> {
  String? _selectedMealType;

  @override
  Widget build(BuildContext context) {
    final recommendedAsync = ref.watch(
      recommendedRecipesProvider(mealType: _selectedMealType),
    );
    final profileAsync = ref.watch(activeHealthProfileProvider);
    final profile = profileAsync.valueOrNull?.profile;

    return Scaffold(
      appBar: AppBar(title: const Text('레시피 추천')),
      body: Column(
        children: [
          // Meal type filter chips
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _FilterChip(
                    label: '전체',
                    selected: _selectedMealType == null,
                    onSelected: () =>
                        setState(() => _selectedMealType = null),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: '아침',
                    selected: _selectedMealType == 'breakfast',
                    onSelected: () =>
                        setState(() => _selectedMealType = 'breakfast'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: '점심',
                    selected: _selectedMealType == 'lunch',
                    onSelected: () =>
                        setState(() => _selectedMealType = 'lunch'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: '저녁',
                    selected: _selectedMealType == 'dinner',
                    onSelected: () =>
                        setState(() => _selectedMealType = 'dinner'),
                  ),
                  const SizedBox(width: 8),
                  _FilterChip(
                    label: '간식',
                    selected: _selectedMealType == 'snack',
                    onSelected: () =>
                        setState(() => _selectedMealType = 'snack'),
                  ),
                ],
              ),
            ),
          ),

          // Active health profile filter banner
          if (profile != null) ...[
            const SizedBox(height: 8),
            _HealthProfileBanner(
              allergies: profile.allergies,
              dietaryPreferences: profile.dietaryPreferences,
              healthConditions: profile.healthConditions,
            ),
          ],

          const SizedBox(height: 8),

          Expanded(
            child: recommendedAsync.when(
              data: (scored) {
                if (scored.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          '추천 레시피가 없습니다.',
                          style: TextStyle(color: Colors.grey),
                        ),
                        SizedBox(height: 8),
                        Text(
                          '냉장고에 재료를 추가해보세요.',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: scored.length,
                  itemBuilder: (context, index) {
                    final item = scored[index];
                    // Health score bar is shown only when health conditions
                    // exist (i.e. healthScore can deviate from 1.0).
                    final showHealthScore = item.healthScore < 1.0 - 0.001 ||
                        item.healthScore > 1.0 + 0.001;

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        onTap: () =>
                            context.push('/recipes/${item.recipe.id}'),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Nutrition tier badge
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.only(bottom: 6),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: _tierColor(item.nutritionTier)
                                        .withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: _tierColor(item.nutritionTier),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: Text(
                                    _tierLabel(item.nutritionTier),
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: _tierColor(item.nutritionTier),
                                    ),
                                  ),
                                ),
                              ),

                              // Recipe name
                              Text(
                                item.recipe.name,
                                style:
                                    Theme.of(context).textTheme.titleSmall,
                              ),

                              const SizedBox(height: 8),

                              // Ingredient matching score bar
                              _ScoreBar(
                                label: '재료 매칭',
                                value: item.matchingScore,
                                color: AppColors.primary,
                              ),

                              // Health score bar (only when health conditions affect score)
                              if (showHealthScore) ...[
                                const SizedBox(height: 6),
                                _ScoreBar(
                                  label: '건강 적합도',
                                  value: item.healthScore,
                                  color: _tierColor(item.nutritionTier),
                                ),
                              ],

                              // Calorie / time / category summary
                              if (item.recipe.nutritionInfo != null) ...[
                                const SizedBox(height: 4),
                                Text(
                                  '${item.recipe.nutritionInfo!.calories.toStringAsFixed(0)} kcal'
                                  ' · ${item.recipe.cookingTimeMinutes}분'
                                  ' · ${item.recipe.category}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors.secondary,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, s) => Center(child: Text('오류: $e')),
            ),
          ),
        ],
      ),
    );
  }

  /// Returns the display color for a given nutrition tier.
  ///
  /// Tier 0 (perfect)    → primary
  /// Tier 1 (good)       → accent
  /// Tier 2 (poor)       → secondary
  /// Tier 3 (unsuitable) → muted
  Color _tierColor(int tier) => switch (tier) {
        0 => AppColors.primary,
        1 => AppColors.accent,
        2 => AppColors.secondary,
        _ => AppColors.muted,
      };

  /// Returns the Korean label for a given nutrition tier.
  String _tierLabel(int tier) => switch (tier) {
        0 => '영양 균형 완벽',
        1 => '영양 양호',
        2 => '영양 미흡',
        _ => '영양 정보 부족',
      };
}

/// Banner that displays the currently active health profile filters.
///
/// Shows allergy, dietary preference, and health condition tags
/// so the user understands what filters are being applied.
class _HealthProfileBanner extends StatelessWidget {
  final List<String> allergies;
  final List<String> dietaryPreferences;
  final List<String> healthConditions;

  const _HealthProfileBanner({
    required this.allergies,
    required this.dietaryPreferences,
    required this.healthConditions,
  });

  @override
  Widget build(BuildContext context) {
    final hasAny = allergies.isNotEmpty ||
        dietaryPreferences.isNotEmpty ||
        healthConditions.isNotEmpty;

    if (!hasAny) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.muted, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.health_and_safety_outlined,
                  size: 14,
                  color: AppColors.secondary,
                ),
                const SizedBox(width: 4),
                Text(
                  '건강 프로필 필터 적용 중',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 4,
              runSpacing: 4,
              children: [
                for (final allergy in allergies)
                  _FilterTag(
                    label: '알레르기: $allergy',
                    color: const Color(0xFFFFEDE8),
                    textColor: const Color(0xFFBA1A1A),
                  ),
                for (final pref in dietaryPreferences)
                  _FilterTag(
                    label: _dietaryLabel(pref),
                    color: const Color(0xFFE8F5E9),
                    textColor: const Color(0xFF1B5E20),
                  ),
                for (final cond in healthConditions)
                  _FilterTag(
                    label: _conditionLabel(cond),
                    color: AppColors.muted.withValues(alpha: 0.4),
                    textColor: AppColors.primary,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _dietaryLabel(String preference) {
    switch (preference) {
      case 'vegetarian':
        return '채식';
      case 'vegan':
        return '완전채식';
      case 'low_carb':
        return '저탄수화물';
      case 'low_sodium':
        return '저나트륨';
      default:
        return preference;
    }
  }

  String _conditionLabel(String condition) {
    switch (condition) {
      case 'hypertension':
        return '고혈압';
      case 'diabetes':
        return '당뇨';
      case 'hyperlipidemia':
        return '고지혈증';
      case 'kidney_disease':
        return '신장질환';
      case 'anemia':
        return '빈혈';
      default:
        return condition;
    }
  }
}

/// A small tag chip used in the health profile banner.
class _FilterTag extends StatelessWidget {
  final String label;
  final Color color;
  final Color textColor;

  const _FilterTag({
    required this.label,
    required this.color,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, color: textColor),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onSelected;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onSelected(),
    );
  }
}

/// A labelled progress bar for displaying a score percentage.
class _ScoreBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _ScoreBar({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label ${(value * 100).toStringAsFixed(0)}%',
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
        const SizedBox(height: 2),
        LinearProgressIndicator(
          value: value,
          backgroundColor: Colors.grey.shade200,
          valueColor: AlwaysStoppedAnimation<Color>(color),
        ),
      ],
    );
  }
}
