import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/utils/dialog_utils.dart';
import '../../../health_profile/presentation/providers/master_data_providers.dart';
import '../../../nutrition/presentation/providers/consumption_log_providers.dart';
import '../../../nutrition/presentation/providers/nutrition_providers.dart';
import '../../../recipe/presentation/providers/recipe_providers.dart';
import '../providers/meal_plan_evaluation_providers.dart';
import '../providers/meal_plan_providers.dart';
import '../../domain/entities/meal_plan.dart';

/// 소수점 인분을 입력받는 다이얼로그.
/// 프리셋 버튼(0.2 / 0.5 / 1.0 / 1.5 / 2.0)과 TextField를 함께 제공.
/// 현재 인분값을 기본값으로 표시하며, 저장 시 double을 반환한다.
Future<double?> _showServingsDialog(
    BuildContext context, double currentServings) async {
  final controller = TextEditingController(
    text: currentServings % 1 == 0
        ? currentServings.toStringAsFixed(0)
        : currentServings.toString(),
  );
  const presets = [0.2, 0.5, 1.0, 1.5, 2.0];
  return showDialog<double>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('인분 수정'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              suffixText: '인분',
              hintText: '예: 0.5',
            ),
            autofocus: true,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: presets.map((p) {
              final label = p % 1 == 0 ? p.toStringAsFixed(0) : p.toString();
              return ActionChip(
                label: Text('${label}인분'),
                onPressed: () {
                  controller.text = label;
                },
              );
            }).toList(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('취소'),
        ),
        FilledButton(
          onPressed: () {
            final v = double.tryParse(controller.text.trim());
            if (v != null && v > 0) Navigator.of(ctx).pop(v);
          },
          child: const Text('저장'),
        ),
      ],
    ),
  );
}

/// Builds a plain-text representation of the plan suitable for the clipboard.
String _buildShareText(MealPlan plan, DateFormat dateFormat) {
  final buf = StringBuffer();
  buf.writeln('식단 플랜: ${plan.name}');
  buf.writeln(
      '기간: ${DateFormat('yyyy.MM.dd').format(plan.startDate)} ~ ${DateFormat('yyyy.MM.dd').format(plan.endDate)}');
  buf.writeln();

  final entriesByDate = <DateTime, List<MealPlanEntry>>{};
  for (final entry in plan.entries) {
    final date =
        DateTime(entry.date.year, entry.date.month, entry.date.day);
    entriesByDate.putIfAbsent(date, () => []).add(entry);
  }
  final sortedDates = entriesByDate.keys.toList()..sort();

  for (final date in sortedDates) {
    buf.writeln('[${dateFormat.format(date)}]');
    final dayEntries = entriesByDate[date]!;
    for (final entry in dayEntries) {
      final servLabel = entry.servings % 1 == 0
          ? '${entry.servings.toStringAsFixed(0)}인분'
          : '${entry.servings}인분';
      final cal = entry.effectiveCalories != null
          ? ' (${entry.effectiveCalories!.toStringAsFixed(0)} kcal)'
          : '';
      buf.writeln(
          '  ${entry.mealTypeLabel}: ${entry.recipeName ?? '-'} $servLabel$cal');
    }
    buf.writeln();
  }
  return buf.toString().trim();
}

class MealPlanDetailScreen extends ConsumerWidget {
  final String planId;

  const MealPlanDetailScreen({super.key, required this.planId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planAsync = ref.watch(mealPlanByIdProvider(planId));
    final dateFormat = DateFormat('M월 d일 (E)', 'ko');

    return planAsync.when(
      data: (plan) {
        if (plan == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('식단 상세')),
            body: const Center(child: Text('식단을 찾을 수 없습니다.')),
          );
        }

        // Group entries by date
        final entriesByDate = <DateTime, List<MealPlanEntry>>{};
        for (final entry in plan.entries) {
          final date = DateTime(
              entry.date.year, entry.date.month, entry.date.day);
          entriesByDate.putIfAbsent(date, () => []).add(entry);
        }
        final sortedDates = entriesByDate.keys.toList()..sort();

        return Scaffold(
          appBar: AppBar(
            title: Text(plan.name),
            actions: [
              IconButton(
                icon: const Icon(Icons.shopping_cart_outlined),
                tooltip: '구매 목록',
                onPressed: () => context.push('/shopping'),
              ),
              IconButton(
                icon: const Icon(Icons.account_balance_wallet_outlined),
                tooltip: '예산 관리',
                onPressed: () => context.push('/budget'),
              ),
              IconButton(
                icon: const Icon(Icons.copy_outlined),
                tooltip: '클립보드에 복사',
                onPressed: () async {
                  final text = _buildShareText(plan, dateFormat);
                  await Clipboard.setData(ClipboardData(text: text));
                  if (context.mounted) {
                    showSuccessSnackBar(context, '클립보드에 복사되었습니다.');
                  }
                },
              ),
            ],
          ),
          body: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: sortedDates.length,
            itemBuilder: (context, index) {
              final date = sortedDates[index];
              final dayEntries = entriesByDate[date]!;
              final totalCal = dayEntries.fold<double>(
                0,
                (sum, e) => sum + (e.effectiveCalories ?? 0.0),
              );
              final evalAsync =
                  ref.watch(mealPlanDayEvaluationProvider(date));
              final eval = evalAsync.valueOrNull;

              // 끼니별 그룹핑: mealType → entries
              final mealTypeOrder = ['breakfast', 'lunch', 'dinner', 'snack'];
              final entriesByMealType = <String, List<MealPlanEntry>>{};
              for (final entry in dayEntries) {
                entriesByMealType
                    .putIfAbsent(entry.mealType, () => [])
                    .add(entry);
              }
              // main/side 순서로 정렬 (main 먼저)
              for (final list in entriesByMealType.values) {
                list.sort((a, b) {
                  final roleOrder = {'main': 0, null: 0, 'side': 1, 'dessert': 2};
                  return (roleOrder[a.dishRole] ?? 0)
                      .compareTo(roleOrder[b.dishRole] ?? 0);
                });
              }
              final sortedMealTypes = mealTypeOrder
                  .where((mt) => entriesByMealType.containsKey(mt))
                  .toList();

              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => _showDayNutritionSheet(
                      context, ref, planId, date, dayEntries),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Date header with daily calorie total + evaluation badge
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              dateFormat.format(date),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary,
                                  ),
                            ),
                            Row(
                              children: [
                                // 건강 제한 기준 평가 배지
                                if (eval != null &&
                                    eval.limitResults.isNotEmpty)
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(right: 6),
                                    child: Tooltip(
                                      message: eval.hasViolations
                                          ? '${eval.violations.length}개 영양 제한 초과'
                                          : '영양 제한 기준 충족',
                                      child: Icon(
                                        eval.hasViolations
                                            ? Icons.warning_amber_rounded
                                            : Icons.check_circle_outline,
                                        size: 16,
                                        color: eval.hasViolations
                                            ? Colors.orange
                                            : Colors.green,
                                      ),
                                    ),
                                  ),
                                if (totalCal > 0)
                                  Text(
                                    '${totalCal.toStringAsFixed(0)} kcal',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .secondary,
                                        ),
                                  ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.chevron_right,
                                  size: 16,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .secondary,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Divider(),
                        // 끼니별 그룹 표시
                        ...sortedMealTypes.map((mealType) {
                          final mealEntries = entriesByMealType[mealType]!;
                          final mealCal = mealEntries.fold<double>(
                            0,
                            (s, e) => s + (e.effectiveCalories ?? 0.0),
                          );
                          return _MealGroupSection(
                            mealType: mealType,
                            entries: mealEntries,
                            mealCal: mealCal,
                            planId: planId,
                            onTapRecipe: (entry) =>
                                context.push('/recipes/${entry.recipeId}'),
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, s) => Scaffold(body: Center(child: Text('오류: $e'))),
    );
  }

  /// Opens the [_DayNutritionSheet] bottom sheet for the given [date].
  void _showDayNutritionSheet(
    BuildContext context,
    WidgetRef ref,
    String planId,
    DateTime date,
    List<MealPlanEntry> entries,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _DayNutritionSheet(
        planId: planId,
        date: date,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _MealGroupSection — 끼니별 그룹 (아침/점심/저녁/간식)
// ---------------------------------------------------------------------------

/// 하나의 끼니(mealType) 그룹: 헤더(끼니명 + 소계 kcal) + 엔트리 목록.
/// 날짜 카드 내부에서 사용된다.
class _MealGroupSection extends ConsumerWidget {
  final String mealType;
  final List<MealPlanEntry> entries;
  final double mealCal;
  final String planId;
  final void Function(MealPlanEntry entry) onTapRecipe;

  const _MealGroupSection({
    required this.mealType,
    required this.entries,
    required this.mealCal,
    required this.planId,
    required this.onTapRecipe,
  });

  String get _mealLabel {
    switch (mealType) {
      case 'breakfast':
        return '아침';
      case 'lunch':
        return '점심';
      case 'dinner':
        return '저녁';
      default:
        return '간식';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 끼니 헤더
          Row(
            children: [
              _MealTypeIcon(mealType: mealType),
              const SizedBox(width: 6),
              Text(
                _mealLabel,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
              if (mealCal > 0) ...[
                const SizedBox(width: 6),
                Text(
                  '${mealCal.toStringAsFixed(0)} kcal',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.secondary,
                      ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          // 엔트리 목록
          ...entries.map((entry) => _MealEntryTile(
                entry: entry,
                planId: planId,
                onTapRecipe: () => onTapRecipe(entry),
              )),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _MealEntryTile — used in the main detail list (card rows)
// ---------------------------------------------------------------------------

/// Individual meal entry tile with popup menu for servings / recipe edit.
/// Used inside the date cards on [MealPlanDetailScreen].
class _MealEntryTile extends ConsumerWidget {
  final MealPlanEntry entry;
  final String planId;
  final VoidCallback onTapRecipe;

  const _MealEntryTile({
    required this.entry,
    required this.planId,
    required this.onTapRecipe,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dishRoleLabel = entry.dishRoleLabel;
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.only(left: 12),
      title: Row(
        children: [
          if (dishRoleLabel.isNotEmpty) ...[
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: entry.dishRole == 'side'
                    ? Colors.teal.shade50
                    : Colors.orange.shade50,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: entry.dishRole == 'side'
                      ? Colors.teal.shade200
                      : Colors.orange.shade200,
                ),
              ),
              child: Text(
                dishRoleLabel,
                style: TextStyle(
                  fontSize: 10,
                  color: entry.dishRole == 'side'
                      ? Colors.teal.shade700
                      : Colors.orange.shade700,
                ),
              ),
            ),
          ],
          if (entry.isLeftover) ...[
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              margin: const EdgeInsets.only(right: 6),
              decoration: BoxDecoration(
                color: Colors.deepOrange.shade50,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.deepOrange.shade200),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.rice_bowl_outlined,
                      size: 10, color: Colors.deepOrange.shade700),
                  const SizedBox(width: 2),
                  Text(
                    '냉장고',
                    style: TextStyle(
                        fontSize: 10, color: Colors.deepOrange.shade700),
                  ),
                ],
              ),
            ),
          ],
          Expanded(child: Text(entry.recipeName ?? '-')),
        ],
      ),
      subtitle: Row(
        children: [
          if (entry.effectiveCalories != null) ...[
            Text(
                '${entry.effectiveCalories!.toStringAsFixed(0)} kcal',
                style: Theme.of(context).textTheme.bodySmall),
            const Text(' · ',
                style: TextStyle(color: Colors.grey)),
          ],
          Text(
            entry.servings % 1 == 0
                ? '${entry.servings.toStringAsFixed(0)}인분'
                : '${entry.servings}인분',
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
      // leftover이되 linkedRecipeId가 있으면(recipeId != leftoverItemId) 탭 가능
      onTap: (entry.isLeftover && entry.recipeId == entry.leftoverItemId)
          ? null
          : onTapRecipe,
      trailing: PopupMenuButton<String>(
        icon: const Icon(Icons.more_vert, size: 18),
        tooltip: '더보기',
        onSelected: (value) {
          if (value == 'servings') _showServingsEdit(context, ref);
          if (value == 'replace_recipe') _showRecipeSearch(context, ref);
        },
        itemBuilder: (ctx) => [
          const PopupMenuItem(
            value: 'servings',
            child: Row(
              children: [
                Icon(Icons.people_outline, size: 18),
                SizedBox(width: 8),
                Text('인분 수정'),
              ],
            ),
          ),
          if (!entry.isLeftover)
            const PopupMenuItem(
              value: 'replace_recipe',
              child: Row(
                children: [
                  Icon(Icons.swap_horiz_outlined, size: 18),
                  SizedBox(width: 8),
                  Text('레시피 교체'),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _showServingsEdit(
      BuildContext context, WidgetRef ref) async {
    final newServings =
        await _showServingsDialog(context, entry.servings);
    if (newServings == null || newServings == entry.servings) return;
    if (!context.mounted) return;
    try {
      await ref
          .read(mealPlanNotifierProvider.notifier)
          .updateEntryServings(planId, entry.id, newServings);
      if (context.mounted) {
        showSuccessSnackBar(context, '인분 수가 수정되었습니다.');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    }
  }

  void _showRecipeSearch(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _RecipeSearchSheet(
        planId: planId,
        entryId: entry.id,
        date: null,
        mealType: null,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _DayNutritionSheet — bottom sheet shown when tapping a date card
// ---------------------------------------------------------------------------

/// Bottom sheet that shows the nutrition summary and meal list for a specific
/// [date] within a meal plan. Supports adding and deleting meal entries.
class _DayNutritionSheet extends ConsumerWidget {
  final String planId;
  final DateTime date;

  const _DayNutritionSheet({
    required this.planId,
    required this.date,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final planAsync = ref.watch(mealPlanByIdProvider(planId));
    final goalsAsync = ref.watch(effectiveGoalsProvider);
    final dateFormat = DateFormat('M월 d일', 'ko');

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return planAsync.when(
          loading: () =>
              const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('오류: $e')),
          data: (plan) {
            if (plan == null) return const SizedBox();

            // Filter entries for the selected date only.
            final dayEntries = plan.entries.where((e) {
              final d = e.date;
              return d.year == date.year &&
                  d.month == date.month &&
                  d.day == date.day;
            }).toList();

            return Column(
              children: [
                // Drag handle bar
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color:
                        Theme.of(context).colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Header row: date label + close button
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Text(
                        '${dateFormat.format(date)} 식단',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium,
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () =>
                            Navigator.of(context).pop(),
                      ),
                    ],
                  ),
                ),
                const Divider(),
                // Scrollable body
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(16),
                    children: [
                      // Nutrition summary with progress bars
                      _NutritionSummarySection(
                        date: date,
                        goalsAsync: goalsAsync,
                      ),
                      const SizedBox(height: 16),
                      // Meal list section
                      Text(
                        '식사 목록',
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall,
                      ),
                      const SizedBox(height: 8),
                      if (dayEntries.isEmpty)
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            '이 날 식사 항목이 없습니다.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      else
                        ...dayEntries.map(
                          (entry) => _SheetMealEntryTile(
                            entry: entry,
                            planId: planId,
                            onTapRecipe: () {
                              Navigator.of(context).pop();
                              context.push(
                                  '/recipes/${entry.recipeId}');
                            },
                          ),
                        ),
                      const SizedBox(height: 16),
                      // Add meal button
                      OutlinedButton.icon(
                        onPressed: () =>
                            _showAddMealFlow(context, ref),
                        icon: const Icon(Icons.add),
                        label: const Text('식사 추가'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// Runs the two-step add flow: meal type selection then recipe search.
  Future<void> _showAddMealFlow(
      BuildContext context, WidgetRef ref) async {
    final mealType = await _selectMealType(context);
    if (mealType == null || !context.mounted) return;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _RecipeSearchSheet(
        planId: planId,
        entryId: null,
        date: date,
        mealType: mealType,
      ),
    );
  }

  /// Shows a simple dialog for selecting the meal type.
  Future<String?> _selectMealType(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('식사 유형 선택'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.of(ctx).pop('breakfast'),
            child: const Text('아침'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(ctx).pop('lunch'),
            child: const Text('점심'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(ctx).pop('dinner'),
            child: const Text('저녁'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.of(ctx).pop('snack'),
            child: const Text('간식'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _NutritionSummarySection — nutrition progress bars card
// ---------------------------------------------------------------------------

/// 칼로리·영양소 DRI 목표 진행 바와 건강 제한 기준 평가를 함께 표시한다.
class _NutritionSummarySection extends ConsumerWidget {
  final DateTime date;
  final AsyncValue<NutritionGoals> goalsAsync;

  const _NutritionSummarySection({
    required this.date,
    required this.goalsAsync,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportAsync = ref.watch(nutritionByDateProvider(date));
    final evalAsync = ref.watch(mealPlanDayEvaluationProvider(date));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── DRI 목표 달성 카드 ──────────────────────────────────────────
        Card(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '영양 섭취 현황',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: 12),
                reportAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) =>
                      Text('영양 정보를 불러올 수 없습니다: $e'),
                  data: (report) {
                    if (report == null) {
                      return const Text(
                        '식사 데이터가 없습니다.',
                        style: TextStyle(color: Colors.grey),
                      );
                    }
                    final goals = goalsAsync.valueOrNull;
                    return Column(
                      children: [
                        _NutrientRow('칼로리', report.calories,
                            goals?.calories, 'kcal'),
                        _NutrientRow('탄수화물', report.carbohydrates,
                            goals?.carbohydrates, 'g'),
                        _NutrientRow(
                            '단백질', report.protein, goals?.protein, 'g'),
                        _NutrientRow(
                            '지방', report.fat, goals?.fat, 'g'),
                        _NutrientRow(
                            '식이섬유', report.fiber, goals?.fiber, 'g'),
                        _NutrientRow(
                            '나트륨', report.sodium, goals?.sodium, 'mg'),
                        if (goals == null)
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              '건강 프로필을 설정하면 목표 대비 달성률을 확인할 수 있어요.',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary,
                                  ),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),

        // ── 건강 제한 기준 평가 카드 ────────────────────────────────────
        evalAsync.when(
          loading: () => const SizedBox.shrink(),
          error: (_, __) => const SizedBox.shrink(),
          data: (eval) {
            if (eval.limitResults.isEmpty) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(top: 12),
              child: _RestrictionEvaluationCard(eval: eval),
            );
          },
        ),
      ],
    );
  }
}

/// A single nutrient row showing label, actual vs. goal, percentage,
/// and a [LinearProgressIndicator].
class _NutrientRow extends StatelessWidget {
  final String label;
  final double actual;
  final double? goal;
  final String unit;

  const _NutrientRow(this.label, this.actual, this.goal, this.unit);

  @override
  Widget build(BuildContext context) {
    final ratio = (goal != null && goal! > 0)
        ? (actual / goal!).clamp(0.0, 1.0)
        : null;
    final pct =
        ratio != null ? '${(ratio * 100).toStringAsFixed(0)}%' : '-';
    final colorScheme = Theme.of(context).colorScheme;
    final isOver = goal != null && actual > goal!;
    final barColor =
        isOver ? colorScheme.error : colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(label,
                  style: Theme.of(context).textTheme.bodySmall),
              const Spacer(),
              Text(
                '${actual.toStringAsFixed(0)} / '
                '${goal?.toStringAsFixed(0) ?? '?'} $unit',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 36,
                child: Text(
                  pct,
                  textAlign: TextAlign.right,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: isOver ? colorScheme.error : null,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          if (ratio != null)
            LinearProgressIndicator(
              value: ratio,
              backgroundColor:
                  colorScheme.surfaceContainerHighest,
              color: barColor,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _RestrictionEvaluationCard — 건강 제한 기준 평가 카드
// ---------------------------------------------------------------------------

/// 건강 프로필의 영양 제한 기준과 실제 섭취량을 비교해 표시한다.
///
/// 초과된 항목은 주황색 경고 아이콘과 함께 상단에 표시된다.
class _RestrictionEvaluationCard extends StatelessWidget {
  final DayNutritionEvaluation eval;

  const _RestrictionEvaluationCard({required this.eval});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasViolations = eval.hasViolations;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 헤더
            Row(
              children: [
                Icon(
                  hasViolations
                      ? Icons.warning_amber_rounded
                      : Icons.check_circle_outline,
                  size: 18,
                  color: hasViolations ? Colors.orange : Colors.green,
                ),
                const SizedBox(width: 6),
                Text(
                  '건강 제한 기준',
                  style: theme.textTheme.titleSmall,
                ),
                const Spacer(),
                if (hasViolations)
                  Text(
                    '${eval.violations.length}개 초과',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.orange.shade700,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                else
                  Text(
                    '모든 기준 충족',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.green.shade700,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '건강 프로필 영양 제한 기준 대비 섭취량',
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade600,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 10),
            ...eval.limitResults.map((r) => _RestrictionRow(result: r)),
          ],
        ),
      ),
    );
  }
}

/// 개별 영양 제한 항목 행.
class _RestrictionRow extends StatelessWidget {
  final NutrientLimitResult result;

  const _RestrictionRow({required this.result});

  @override
  Widget build(BuildContext context) {
    final isOver = result.isOver;
    final displayRatio = result.ratio.clamp(0.0, 1.0);
    final barColor =
        isOver ? Colors.orange.shade700 : Colors.green.shade600;
    final theme = Theme.of(context);
    final isMilligram = result.unit == 'mg';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isOver
                    ? Icons.warning_amber_rounded
                    : Icons.check_circle_outline,
                size: 14,
                color: isOver ? Colors.orange.shade700 : Colors.green,
              ),
              const SizedBox(width: 4),
              Text(result.label,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(fontWeight: FontWeight.w500)),
              const Spacer(),
              Text(
                '${result.actual.toStringAsFixed(isMilligram ? 0 : 1)} / '
                '${result.limit.toStringAsFixed(0)} ${result.unit}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: isOver ? Colors.orange.shade700 : null,
                ),
              ),
              const SizedBox(width: 8),
              SizedBox(
                width: 40,
                child: Text(
                  '${(result.ratio * 100).toStringAsFixed(0)}%',
                  textAlign: TextAlign.right,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isOver ? Colors.orange.shade700 : null,
                    fontWeight: isOver ? FontWeight.bold : null,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: displayRatio,
              minHeight: 6,
              backgroundColor:
                  theme.colorScheme.surfaceContainerHighest,
              color: barColor,
            ),
          ),
          if (result.reason != null && result.reason!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                result.reason!,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: Colors.grey.shade500,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _SheetMealEntryTile — meal entry tile used inside _DayNutritionSheet
// ---------------------------------------------------------------------------

/// Meal entry tile used inside [_DayNutritionSheet].
/// Supports servings edit, recipe replace, and delete (with confirmation dialog).
class _SheetMealEntryTile extends ConsumerWidget {
  final MealPlanEntry entry;
  final String planId;
  final VoidCallback onTapRecipe;

  const _SheetMealEntryTile({
    required this.entry,
    required this.planId,
    required this.onTapRecipe,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final consumedAsync =
        ref.watch(isMealPlanEntryConsumedProvider(entry.id));
    final isConsumed = consumedAsync.valueOrNull ?? false;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          _MealTypeIcon(mealType: entry.mealType),
          const SizedBox(width: 12),
          Expanded(
            child: InkWell(
              onTap: (entry.isLeftover && entry.recipeId == entry.leftoverItemId)
                  ? null
                  : onTapRecipe,
              borderRadius: BorderRadius.circular(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      if (entry.isLeftover) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 1),
                          margin: const EdgeInsets.only(right: 6),
                          decoration: BoxDecoration(
                            color: Colors.deepOrange.shade50,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                                color: Colors.deepOrange.shade200),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.rice_bowl_outlined,
                                  size: 10,
                                  color: Colors.deepOrange.shade700),
                              const SizedBox(width: 2),
                              Text(
                                '냉장고',
                                style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.deepOrange.shade700),
                              ),
                            ],
                          ),
                        ),
                      ],
                      Flexible(
                        child: Text(
                          entry.recipeName ?? '-',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        entry.mealTypeLabel,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      if (entry.recipeCalories != null) ...[
                        Text(
                          ' · ${entry.recipeCalories!.toStringAsFixed(0)} kcal',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                      Text(
                        ' · ${entry.servings % 1 == 0 ? entry.servings.toStringAsFixed(0) : entry.servings}인분',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          // Consume toggle button
          _ConsumeButton(
            isConsumed: isConsumed,
            onTap: () => _handleConsumeTap(context, ref, isConsumed),
          ),
          // Overflow menu
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, size: 18),
            onSelected: (value) async {
              if (value == 'servings') {
                await _showServingsEdit(context, ref);
              } else if (value == 'replace') {
                if (context.mounted) _showRecipeSearch(context, ref);
              } else if (value == 'delete') {
                await _confirmDelete(context, ref);
              }
            },
            itemBuilder: (ctx) => [
              const PopupMenuItem(
                value: 'servings',
                child: Text('인분 수정'),
              ),
              const PopupMenuItem(
                value: 'replace',
                child: Text('레시피 교체'),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Text(
                  '삭제',
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Handles the consume button tap.
  ///
  /// If the entry is already consumed, shows a confirmation dialog before
  /// reverting. If not consumed, triggers the log creation immediately.
  Future<void> _handleConsumeTap(
      BuildContext context, WidgetRef ref, bool isConsumed) async {
    if (isConsumed) {
      // Ask for confirmation before removing the log.
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('섭취 완료 취소'),
          content: const Text(
            '섭취 완료를 취소할까요? 기록도 함께 삭제됩니다',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('아니오'),
            ),
            FilledButton(
              style:
                  FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('삭제'),
            ),
          ],
        ),
      );
      if (confirmed != true || !context.mounted) return;
    }

    try {
      await ref
          .read(consumptionLogNotifierProvider.notifier)
          .togglePlanEntryConsumed(entry, isConsumed);
      if (!isConsumed && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('섭취가 기록되었습니다')),
        );
        print('[consumption-log/toggle] entry ${entry.id} '
            '"${entry.recipeName}" marked consumed');
      } else if (isConsumed && context.mounted) {
        print('[consumption-log/toggle] entry ${entry.id} '
            '"${entry.recipeName}" unchecked — log deleted');
      }
    } catch (e) {
      print('[consumption-log/toggle] ${e.runtimeType}: '
          'toggle failed for entry ${entry.id}: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    }
  }

  Future<void> _showServingsEdit(
      BuildContext context, WidgetRef ref) async {
    final newServings =
        await _showServingsDialog(context, entry.servings);
    if (newServings == null || newServings == entry.servings) return;
    if (!context.mounted) return;
    try {
      await ref
          .read(mealPlanNotifierProvider.notifier)
          .updateEntryServings(planId, entry.id, newServings);
      if (context.mounted) {
        showSuccessSnackBar(context, '인분 수가 수정되었습니다.');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    }
  }

  void _showRecipeSearch(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _RecipeSearchSheet(
        planId: planId,
        entryId: entry.id,
        date: null,
        mealType: null,
      ),
    );
  }

  /// Shows a confirmation dialog then deletes the entry on confirmation.
  Future<void> _confirmDelete(
      BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('식사 항목 삭제'),
        content: const Text('이 식사 항목을 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('취소'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
                backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('삭제'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    try {
      await ref
          .read(mealPlanNotifierProvider.notifier)
          .deleteEntry(planId, entry.id);
      if (context.mounted) {
        showSuccessSnackBar(context, '식사 항목이 삭제되었습니다.');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    }
  }
}

// ---------------------------------------------------------------------------
// _RecipeSearchSheet — recipe search for both replace and add flows
// ---------------------------------------------------------------------------

/// Bottom sheet that lets the user search recipes.
///
/// - Replace mode: [entryId] is non-null. Calls [updateEntryRecipe].
/// - Add mode: [entryId] is null. Requires [date] and [mealType]. Calls [addEntry].
class _RecipeSearchSheet extends ConsumerStatefulWidget {
  final String planId;

  /// Non-null when replacing an existing entry; null when adding a new one.
  final String? entryId;

  /// Required in add mode (entryId == null).
  final DateTime? date;

  /// Required in add mode (entryId == null).
  final String? mealType;

  const _RecipeSearchSheet({
    required this.planId,
    required this.entryId,
    required this.date,
    required this.mealType,
  });

  @override
  ConsumerState<_RecipeSearchSheet> createState() =>
      _RecipeSearchSheetState();
}

class _RecipeSearchSheetState
    extends ConsumerState<_RecipeSearchSheet> {
  final _searchController = TextEditingController();
  String _query = '';
  String _selectedCategory = '전체';

  // 카테고리는 DB에서 로드 (recipeCategoriesProvider)

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipesProvider);
    final isAddMode = widget.entryId == null;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        return Column(
          children: [
            // Fixed header
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(16, 16, 8, 0),
              child: Row(
                children: [
                  Text(
                    isAddMode ? '레시피 선택' : '레시피 검색',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close),
                    tooltip: '닫기',
                    onPressed: () =>
                        Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
            // Search bar
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              child: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: '레시피 이름 검색',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (value) =>
                    setState(() => _query = value.trim()),
              ),
            ),
            // Category chips (DB)
            ref.watch(recipeCategoriesProvider).when(
                  data: (cats) {
                    final allCats = ['전체', ...cats];
                    return SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16),
                        itemCount: allCats.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = allCats[index];
                          final isSelected =
                              _selectedCategory == category;
                          return FilterChip(
                            label: Text(category),
                            selected: isSelected,
                            onSelected: (_) => setState(() =>
                                _selectedCategory = category),
                          );
                        },
                      ),
                    );
                  },
                  loading: () => const SizedBox(
                      height: 40,
                      child: Center(
                          child: SizedBox(
                              height: 16,
                              width: 16,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2)))),
                  error: (_, __) {
                    const fallback = [
                      '전체',
                      '한식',
                      '양식',
                      '중식',
                      '일식',
                      '기타'
                    ];
                    return SizedBox(
                      height: 40,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16),
                        itemCount: fallback.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final category = fallback[index];
                          final isSelected =
                              _selectedCategory == category;
                          return FilterChip(
                            label: Text(category),
                            selected: isSelected,
                            onSelected: (_) => setState(() =>
                                _selectedCategory = category),
                          );
                        },
                      ),
                    );
                  },
                ),
            const SizedBox(height: 8),
            // Recipe list
            Expanded(
              child: recipesAsync.when(
                loading: () => const Center(
                    child: CircularProgressIndicator()),
                error: (e, _) => Center(
                    child: Text('레시피를 불러올 수 없습니다: $e')),
                data: (recipes) {
                  final filtered = recipes.where((r) {
                    final matchesQuery = _query.isEmpty ||
                        r.name
                            .toLowerCase()
                            .contains(_query.toLowerCase());
                    final matchesCategory =
                        _selectedCategory == '전체' ||
                            r.category == _selectedCategory;
                    return matchesQuery && matchesCategory;
                  }).toList();

                  if (filtered.isEmpty) {
                    return const Center(
                      child: Text('검색 결과가 없습니다.'),
                    );
                  }

                  return ListView.builder(
                    controller: scrollController,
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final recipe = filtered[index];
                      final calories =
                          recipe.nutritionInfo?.calories;
                      return ListTile(
                        title: Text(recipe.name),
                        subtitle: Text(
                          [
                            recipe.category,
                            recipe.mealTypeLabel,
                            if (calories != null)
                              '${calories.toStringAsFixed(0)} kcal',
                          ].join(' · '),
                        ),
                        onTap: () =>
                            _selectRecipe(context, recipe.id),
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

  /// Handles recipe selection for both replace mode and add mode.
  Future<void> _selectRecipe(
      BuildContext context, String recipeId) async {
    try {
      if (widget.entryId != null) {
        // Replace mode: update existing entry's recipe.
        await ref
            .read(mealPlanNotifierProvider.notifier)
            .updateEntryRecipe(
                widget.planId, widget.entryId!, recipeId);
        if (context.mounted) {
          Navigator.of(context).pop();
          showSuccessSnackBar(context, '레시피가 변경되었습니다.');
        }
      } else {
        // Add mode: insert a new meal plan entry.
        await ref
            .read(mealPlanNotifierProvider.notifier)
            .addEntry(
              planId: widget.planId,
              date: widget.date!,
              mealType: widget.mealType!,
              recipeId: recipeId,
            );
        if (context.mounted) {
          Navigator.of(context).pop();
          showSuccessSnackBar(context, '식사 항목이 추가되었습니다.');
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('오류: $e')),
        );
      }
    }
  }
}

// ---------------------------------------------------------------------------
// _MealTypeIcon — shared icon widget
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// _ConsumeButton — compact toggle for the consumed state
// ---------------------------------------------------------------------------

/// Displays an outlined or filled button indicating whether an entry has been
/// consumed. Tapping it triggers the toggle callback.
class _ConsumeButton extends StatelessWidget {
  final bool isConsumed;
  final VoidCallback onTap;

  const _ConsumeButton({required this.isConsumed, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (isConsumed) {
      return FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: Colors.green,
          padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8)),
        ),
        child: const Text(
          '✓ 섭취 완료',
          style: TextStyle(fontSize: 12),
        ),
      );
    }

    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8)),
        side: BorderSide(color: Colors.grey.shade400),
        foregroundColor: Colors.grey.shade600,
      ),
      child: const Text('섭취', style: TextStyle(fontSize: 12)),
    );
  }
}

// ---------------------------------------------------------------------------
// _MealTypeIcon — shared icon widget
// ---------------------------------------------------------------------------

class _MealTypeIcon extends StatelessWidget {
  final String mealType;

  const _MealTypeIcon({required this.mealType});

  @override
  Widget build(BuildContext context) {
    IconData icon;
    switch (mealType) {
      case 'breakfast':
        icon = Icons.wb_sunny_outlined;
      case 'lunch':
        icon = Icons.wb_cloudy_outlined;
      case 'dinner':
        icon = Icons.nights_stay_outlined;
      default:
        icon = Icons.coffee_outlined;
    }
    return Icon(icon,
        color: Theme.of(context).colorScheme.secondary, size: 20);
  }
}
