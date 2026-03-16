import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/nutrition_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../fridge/presentation/providers/fridge_providers.dart';
import '../../../health_profile/domain/entities/health_profile.dart';
import '../../../health_profile/presentation/providers/health_profile_providers.dart';
import '../../../meal_plan/domain/entities/meal_plan.dart';
import '../../../meal_plan/presentation/providers/meal_plan_providers.dart';
import '../../../nutrition/domain/entities/nutrition_report.dart';
import '../../../nutrition/presentation/providers/nutrition_providers.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';

const _weekDayLabels = ['월', '화', '수', '목', '금', '토', '일'];

/// Priority level for a nutrient display item in the dashboard.
enum NutrientPriority { high, normal, low }

/// A single nutrient item prepared for dashboard display,
/// including its priority level derived from the user's health conditions.
class DashboardNutrientItem {
  final String key;
  final String label;
  final double actual;
  final double goal;
  final String unit;
  final bool isHighlighted;
  final NutrientPriority priority;
  final String? conditionLabel;

  const DashboardNutrientItem({
    required this.key,
    required this.label,
    required this.actual,
    required this.goal,
    required this.unit,
    required this.isHighlighted,
    required this.priority,
    this.conditionLabel,
  });
}

/// Maps each health condition code to the nutrient keys that should be
/// highlighted and the Korean label to display alongside them.
const _conditionNutrientMap = <String, Map<String, String>>{
  'hypertension': {'sodium': '고혈압', 'potassium': '고혈압'},
  'diabetes': {'sugar': '당뇨', 'carbohydrates': '당뇨'},
  'hyperlipidemia': {'saturatedFat': '고지혈증', 'fat': '고지혈증'},
  'kidney_disease': {'protein': '신장질환', 'potassium': '신장질환'},
  'anemia': {'iron': '빈혈', 'vitaminC': '빈혈'},
};

/// The fixed display order and metadata for all 12 trackable nutrients.
const _allNutrientKeys = [
  'calories',
  'carbohydrates',
  'protein',
  'fat',
  'fiber',
  'sugar',
  'saturatedFat',
  'sodium',
  'potassium',
  'calcium',
  'iron',
  'vitaminC',
];

/// The 4 base nutrients always shown at normal priority when no condition
/// applies.
const _baseNutrientKeys = {'calories', 'carbohydrates', 'protein', 'fat'};

/// Builds the sorted list of [DashboardNutrientItem] from nutrition data,
/// goals, and the user's active health conditions.
///
/// Sort order: high → normal → low.
List<DashboardNutrientItem> _buildNutrientItems({
  required NutritionReport nutrition,
  required NutritionGoals goals,
  required List<String> healthConditions,
}) {
  // Collect all highlighted nutrient keys from active conditions.
  final highlightedKeys = <String, String>{};
  for (final condition in healthConditions) {
    final nutrients = _conditionNutrientMap[condition] ?? {};
    highlightedKeys.addAll(nutrients);
  }

  // Helper to read the actual value from the report by nutrient key.
  double actualFor(String key) {
    switch (key) {
      case 'calories':
        return nutrition.calories;
      case 'carbohydrates':
        return nutrition.carbohydrates;
      case 'protein':
        return nutrition.protein;
      case 'fat':
        return nutrition.fat;
      case 'fiber':
        return nutrition.fiber;
      case 'sugar':
        return nutrition.sugar;
      case 'saturatedFat':
        return nutrition.saturatedFat;
      case 'sodium':
        return nutrition.sodium;
      case 'potassium':
        return nutrition.potassium;
      case 'calcium':
        return nutrition.calcium;
      case 'iron':
        return nutrition.iron;
      case 'vitaminC':
        return nutrition.vitaminC;
      default:
        return 0.0;
    }
  }

  final items = _allNutrientKeys.map((key) {
    final isHighlighted = highlightedKeys.containsKey(key);
    final isBase = _baseNutrientKeys.contains(key);

    final NutrientPriority priority;
    if (isHighlighted) {
      priority = NutrientPriority.high;
    } else if (isBase) {
      priority = NutrientPriority.normal;
    } else {
      priority = NutrientPriority.low;
    }

    return DashboardNutrientItem(
      key: key,
      label: NutritionConstants.nutrientNames[key] ?? key,
      actual: actualFor(key),
      goal: goals.goalFor(key),
      unit: NutritionConstants.nutrientUnits[key] ?? '',
      isHighlighted: isHighlighted,
      priority: priority,
      conditionLabel: highlightedKeys[key],
    );
  }).toList();

  // Sort: high first, then normal, then low.
  items.sort((a, b) => a.priority.index.compareTo(b.priority.index));
  return items;
}

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fridgeItemsAsync = ref.watch(fridgeItemsProvider);
    final expiringAsync = ref.watch(expiringItemsProvider);
    final expiredItems = ref.watch(expiredItemsProvider);
    final recipesAsync = ref.watch(recipesProvider);
    final todayNutritionAsync = ref.watch(todayNutritionProvider);
    final goalsAsync = ref.watch(nutritionGoalsProvider);
    final weeklySummary = ref.watch(weeklyMealSummaryProvider);
    final activeProfileAsync = ref.watch(activeHealthProfileProvider);

    final expiredCount = expiredItems.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ReFeco'),
        centerTitle: false,
        actions: [
          if (expiredCount > 0)
            Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  icon: const Icon(Icons.warning_amber_rounded),
                  color: AppColors.accent,
                  onPressed: () => context.go('/fridge'),
                  tooltip: '만료된 재료 확인',
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: Badge.count(
                    count: expiredCount,
                    backgroundColor: Colors.red,
                  ),
                ),
              ],
            ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => context.push('/shopping'),
            tooltip: '구매 목록',
          ),
          IconButton(
            icon: const Icon(Icons.account_balance_wallet_outlined),
            onPressed: () => context.push('/budget'),
            tooltip: '예산 관리',
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () => context.push('/settings/profile'),
            tooltip: '내 계정',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(fridgeItemsProvider);
          ref.invalidate(expiringItemsProvider);
          ref.invalidate(expiredItemsProvider);
          ref.invalidate(recipesProvider);
          ref.invalidate(todayNutritionProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Summary card row — responsive using Row + Expanded so each
            // card always takes equal width regardless of screen size.
            _SummaryCardRow(
              fridgeItemsAsync: fridgeItemsAsync,
              expiringAsync: expiringAsync,
              recipesAsync: recipesAsync,
            ),
            const SizedBox(height: 16),
            // Weekly meal summary card with day-tab selection.
            _WeeklySummaryCard(summary: weeklySummary),
            const SizedBox(height: 16),
            // Expiring items section — Card Embedded layout.
            expiringAsync.when(
              data: (expiring) {
                if (expiring.isEmpty) return const SizedBox();
                return _ExpiringItemsCard(expiring: expiring);
              },
              loading: () => const SizedBox(),
              error: (_, __) => const SizedBox(),
            ),
            // Today's nutrition card with condition-based nutrient priority.
            _NutritionCard(
              todayNutritionAsync: todayNutritionAsync,
              goalsAsync: goalsAsync,
              activeProfileAsync: activeProfileAsync,
            ),
            const SizedBox(height: 16),
            // Quick action buttons.
            Text('빠른 액션',
                style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _QuickActionButton(
                    icon: Icons.add,
                    label: '재료 추가',
                    onTap: () => context.push('/fridge/add'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickActionButton(
                    icon: Icons.recommend,
                    label: '레시피 추천',
                    onTap: () => context.push('/recipes/recommend'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _QuickActionButton(
                    icon: Icons.auto_awesome,
                    label: '플랜 생성',
                    onTap: () => context.push('/meal-plan/generate'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Recent recipes section.
            recipesAsync.when(
              data: (recipes) {
                if (recipes.isEmpty) return const SizedBox();
                final recent = recipes.take(3).toList();
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('최근 레시피',
                            style: Theme.of(context).textTheme.titleSmall),
                        TextButton(
                          onPressed: () => context.go('/recipes'),
                          child: const Text('전체보기'),
                        ),
                      ],
                    ),
                    ...recent.map((recipe) => ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .primaryContainer,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(Icons.restaurant,
                                size: 18,
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary),
                          ),
                          title: Text(recipe.name,
                              style: const TextStyle(fontSize: 13)),
                          subtitle: Text(
                            '${recipe.category} · ${recipe.mealTypeLabel} · ${recipe.cookingTimeMinutes}분',
                            style: const TextStyle(fontSize: 11),
                          ),
                          onTap: () =>
                              context.push('/recipes/${recipe.id}'),
                        )),
                  ],
                );
              },
              loading: () => const SizedBox(),
              error: (_, __) => const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Summary card row
// ---------------------------------------------------------------------------

/// Renders the two summary cards (fridge count, recipe count) in a responsive
/// Row where each card takes equal space via [Expanded].
class _SummaryCardRow extends StatelessWidget {
  final AsyncValue<dynamic> fridgeItemsAsync;
  final AsyncValue<dynamic> expiringAsync;
  final AsyncValue<dynamic> recipesAsync;

  const _SummaryCardRow({
    required this.fridgeItemsAsync,
    required this.expiringAsync,
    required this.recipesAsync,
  });

  @override
  Widget build(BuildContext context) {
    final fridgeCount =
        (fridgeItemsAsync.valueOrNull as List?)?.length.toString() ?? '-';
    final recipeCount =
        (recipesAsync.valueOrNull as List?)?.length.toString() ?? '-';
    final expiringCount = (expiringAsync.valueOrNull as List?)?.length ?? 0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _SummaryCard(
            icon: Icons.kitchen,
            title: '냉장고',
            value: fridgeCount,
            unit: '개 재료',
            color: AppColors.primary,
            badgeCount: expiringCount,
            onTap: () => GoRouter.of(context).go('/fridge'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SummaryCard(
            icon: Icons.restaurant_menu,
            title: '레시피',
            value: recipeCount,
            unit: '개',
            color: AppColors.accent,
            onTap: () => GoRouter.of(context).go('/recipes'),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Expiring items — Card Embedded layout
// ---------------------------------------------------------------------------

/// Wraps the expiring ingredient list inside a single [Card] so it appears
/// embedded rather than as a loose list of items.
class _ExpiringItemsCard extends StatelessWidget {
  final List<dynamic> expiring;

  const _ExpiringItemsCard({required this.expiring});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          elevation: 1,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '유통기한 임박 (${expiring.length})',
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(color: AppColors.accent),
                    ),
                    TextButton(
                      onPressed: () => GoRouter.of(context).go('/fridge'),
                      child: const Text('전체보기'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 72,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: expiring.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (ctx, i) {
                      final item = expiring[i];
                      return _ExpiringChip(item: item);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

/// A small chip-style card representing a single expiring fridge item.
class _ExpiringChip extends StatelessWidget {
  final dynamic item;

  const _ExpiringChip({required this.item});

  @override
  Widget build(BuildContext context) {
    final name = item.ingredient?.name as String? ?? '-';
    final expDate = item.expirationDate as DateTime?;
    final dateLabel = expDate != null
        ? '${expDate.month}/${expDate.day}'
        : '';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.muted, width: 0.8),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
          if (dateLabel.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              dateLabel,
              style: const TextStyle(
                color: AppColors.accent,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Nutrition card with condition-based priority algorithm
// ---------------------------------------------------------------------------

/// Renders the "오늘의 영양" card.
///
/// When [todayNutritionAsync] has data, displays:
/// - Calorie summary with progress bar
/// - Full 12-nutrient list sorted by health-condition priority
///
/// When there is no nutrition data, shows a placeholder message.
class _NutritionCard extends StatelessWidget {
  final AsyncValue<NutritionReport?> todayNutritionAsync;
  final AsyncValue<NutritionGoals> goalsAsync;
  final AsyncValue<HealthProfileWithRestrictions?> activeProfileAsync;

  const _NutritionCard({
    required this.todayNutritionAsync,
    required this.goalsAsync,
    required this.activeProfileAsync,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('오늘의 영양',
                    style: Theme.of(context).textTheme.titleSmall),
                TextButton(
                  onPressed: () => GoRouter.of(context).go('/nutrition'),
                  child: const Text('상세보기'),
                ),
              ],
            ),
            todayNutritionAsync.when(
              data: (nutrition) {
                if (nutrition == null) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text('오늘 기록된 식사가 없습니다.',
                        style: TextStyle(color: Colors.grey)),
                  );
                }

                final goals = goalsAsync.valueOrNull ?? NutritionGoals.defaults();
                final healthConditions = activeProfileAsync.valueOrNull
                        ?.profile.healthConditions ??
                    [];

                final nutrients = _buildNutrientItems(
                  nutrition: nutrition,
                  goals: goals,
                  healthConditions: healthConditions,
                );

                final calorieRatio =
                    (nutrition.calories / goals.calories).clamp(0.0, 1.0);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${nutrition.calories.toStringAsFixed(0)} kcal',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        Text(
                          '/ ${goals.calories.toStringAsFixed(0)} kcal',
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: calorieRatio,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 16),
                    // Full nutrient list with condition-based priority.
                    ...nutrients.map((n) => _NutrientRow(item: n)),
                  ],
                );
              },
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: LinearProgressIndicator(),
              ),
              error: (_, __) => const SizedBox(),
            ),
          ],
        ),
      ),
    );
  }
}

/// Renders a single nutrient row with a progress bar.
///
/// High-priority nutrients (tied to a health condition) are shown with a
/// warning colour and a condition label badge.
class _NutrientRow extends StatelessWidget {
  final DashboardNutrientItem item;

  const _NutrientRow({required this.item});

  @override
  Widget build(BuildContext context) {
    final ratio = item.goal > 0
        ? (item.actual / item.goal).clamp(0.0, 1.0)
        : 0.0;

    final Color barColor;
    final Color labelColor;
    if (item.priority == NutrientPriority.high) {
      barColor = Colors.red.shade400;
      labelColor = Colors.red.shade600;
    } else if (item.priority == NutrientPriority.normal) {
      barColor = AppColors.primary;
      labelColor = AppColors.primary;
    } else {
      barColor = AppColors.secondary;
      labelColor = Colors.grey;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (item.priority == NutrientPriority.high)
                Padding(
                  padding: const EdgeInsets.only(right: 4),
                  child: Icon(Icons.warning_amber_rounded,
                      size: 14, color: labelColor),
                ),
              Text(
                item.label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: item.isHighlighted
                      ? FontWeight.w600
                      : FontWeight.normal,
                  color: labelColor,
                ),
              ),
              if (item.conditionLabel != null) ...[
                const SizedBox(width: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.red.shade200, width: 0.5),
                  ),
                  child: Text(
                    item.conditionLabel!,
                    style: TextStyle(
                        fontSize: 9, color: Colors.red.shade700),
                  ),
                ),
              ],
              const Spacer(),
              Text(
                '${item.actual.toStringAsFixed(1)} / ${item.goal.toStringAsFixed(0)} ${item.unit}',
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: ratio,
            minHeight: 5,
            borderRadius: BorderRadius.circular(3),
            color: barColor,
            backgroundColor: AppColors.surface,
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Weekly meal summary card — day tab with meal entries
// ---------------------------------------------------------------------------

/// A stateful card that shows the weekly meal completion dots and,
/// when the user taps a day dot, expands to show that day's meal entries.
///
/// Uses [ConsumerStatefulWidget] because it both holds local tab state and
/// needs to watch [mealPlansProvider] to retrieve entry details.
class _WeeklySummaryCard extends ConsumerStatefulWidget {
  final WeeklyMealSummary summary;

  const _WeeklySummaryCard({required this.summary});

  @override
  ConsumerState<_WeeklySummaryCard> createState() =>
      _WeeklySummaryCardState();
}

class _WeeklySummaryCardState extends ConsumerState<_WeeklySummaryCard> {
  /// Index of the selected weekday (0 = Monday … 6 = Sunday).
  /// Defaults to today; tapping the same day again deselects.
  int? _selectedDay;

  @override
  void initState() {
    super.initState();
    // Default to today so the user sees today's meals immediately.
    _selectedDay = DateTime.now().weekday - 1;
  }

  /// Returns entries for [dayIndex] from all meal plans, sorted by meal type
  /// order (breakfast, lunch, dinner, snack).
  List<MealPlanEntry> _entriesForDay(List<MealPlan> plans, int dayIndex) {
    final now = DateTime.now();
    final weekStart = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - 1));
    final targetDate = weekStart.add(Duration(days: dayIndex));

    final entries = <MealPlanEntry>[];
    for (final plan in plans) {
      for (final entry in plan.entries) {
        if (entry.date.year == targetDate.year &&
            entry.date.month == targetDate.month &&
            entry.date.day == targetDate.day) {
          entries.add(entry);
        }
      }
    }

    // Sort by canonical meal-type order.
    const order = ['breakfast', 'lunch', 'dinner', 'snack'];
    entries.sort((a, b) {
      final ai = order.indexOf(a.mealType);
      final bi = order.indexOf(b.mealType);
      return ai.compareTo(bi);
    });

    return entries;
  }

  IconData _mealTypeIcon(String mealType) {
    switch (mealType) {
      case 'breakfast':
        return Icons.wb_sunny_outlined;
      case 'lunch':
        return Icons.wb_cloudy_outlined;
      case 'dinner':
        return Icons.nights_stay_outlined;
      case 'snack':
        return Icons.coffee_outlined;
      default:
        return Icons.restaurant_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now().weekday - 1; // 0=Mon … 6=Sun
    final plans = ref.watch(mealPlansProvider).valueOrNull ?? [];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('이번 주 식단',
                    style: Theme.of(context).textTheme.titleSmall),
                Text(
                  '${widget.summary.daysWithMeals}/${widget.summary.totalDays}일',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Day-dot row — each dot is tappable to show that day's entries.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(7, (i) {
                final done = widget.summary.dailyStatus[i];
                final isToday = i == today;
                final isSelected = _selectedDay == i;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      // Tapping the already-selected day deselects it.
                      _selectedDay = isSelected ? null : i;
                    });
                  },
                  child: Column(
                    children: [
                      Text(
                        _weekDayLabels[i],
                        style: TextStyle(
                          fontSize: 11,
                          color: isSelected
                              ? AppColors.primary
                              : isToday
                                  ? AppColors.primary
                                  : Colors.grey,
                          fontWeight: (isToday || isSelected)
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      const SizedBox(height: 4),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: done
                              ? AppColors.primary
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? AppColors.accent
                                : isToday
                                    ? AppColors.primary
                                    : done
                                        ? AppColors.primary
                                        : AppColors.surface,
                            width: isSelected
                                ? 2.5
                                : isToday
                                    ? 2.5
                                    : 1.5,
                          ),
                        ),
                        child: done
                            ? const Icon(Icons.check,
                                size: 14, color: Colors.white)
                            : null,
                      ),
                    ],
                  ),
                );
              }),
            ),
            // Expandable meal entry list for the selected day.
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) => FadeTransition(
                opacity: animation,
                child: SizeTransition(
                  sizeFactor: animation,
                  axisAlignment: -1,
                  child: child,
                ),
              ),
              child: _selectedDay == null
                  ? const SizedBox.shrink(key: ValueKey('none'))
                  : _DayMealList(
                      key: ValueKey(_selectedDay),
                      dayLabel: _weekDayLabels[_selectedDay!],
                      entries: _entriesForDay(plans, _selectedDay!),
                      mealTypeIcon: _mealTypeIcon,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Displays the meal entries for a selected weekday below the dot row.
class _DayMealList extends StatelessWidget {
  final String dayLabel;
  final List<MealPlanEntry> entries;
  final IconData Function(String) mealTypeIcon;

  const _DayMealList({
    super.key,
    required this.dayLabel,
    required this.entries,
    required this.mealTypeIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(height: 1),
          const SizedBox(height: 10),
          Text(
            '$dayLabel요일 식단',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.secondary,
            ),
          ),
          const SizedBox(height: 6),
          if (entries.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 6),
              child: Text(
                '식사 기록 없음',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            )
          else
            ...entries.map((entry) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      Icon(
                        mealTypeIcon(entry.mealType),
                        size: 14,
                        color: AppColors.secondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        entry.mealTypeLabel,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.secondary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          entry.recipeName ?? '-',
                          style: const TextStyle(fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Shared small widgets
// ---------------------------------------------------------------------------

class _SummaryCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String unit;
  final Color color;
  final VoidCallback onTap;
  final int badgeCount;

  const _SummaryCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.unit,
    required this.color,
    required this.onTap,
    this.badgeCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: const BorderRadius.all(Radius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(icon, color: color),
                    const Spacer(),
                    if (badgeCount > 0)
                      Badge.count(
                        count: badgeCount,
                        backgroundColor: AppColors.accent,
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(unit,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
                Text(title,
                    style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 4),
              Text(
                label,
                style: const TextStyle(fontSize: 11),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
