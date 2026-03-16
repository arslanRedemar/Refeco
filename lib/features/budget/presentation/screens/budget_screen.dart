import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/route_paths.dart';
import '../../../meal_plan/presentation/providers/meal_plan_providers.dart';
import '../providers/budget_providers.dart';
import '../widgets/budget_detail_sheet.dart';

/// Main budget screen showing daily meal costs for the active meal plan.
///
/// Displays costs grouped by date and meal type with an expandable tree.
/// Also lets the user configure the daily budget spending limit.
class BudgetScreen extends ConsumerWidget {
  const BudgetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plansAsync = ref.watch(mealPlansProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('예산 관리'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: '식재료 가격 설정',
            onPressed: () => context.push(RoutePaths.budgetPrices),
          ),
        ],
      ),
      body: plansAsync.when(
        data: (plans) {
          final activePlans = plans.where((p) => p.isActive).toList();
          if (activePlans.isEmpty) {
            return const _EmptyBudgetView();
          }
          // Use the first active plan.
          final plan = activePlans.first;
          return _BudgetBody(planId: plan.id);
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) {
          print('[budget/screen] ${e.runtimeType}: Failed to load meal plans: $e');
          return Center(child: Text('오류: $e'));
        },
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Empty state
// ---------------------------------------------------------------------------

class _EmptyBudgetView extends StatelessWidget {
  const _EmptyBudgetView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.account_balance_wallet_outlined,
                size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              '활성 식단 플랜이 없습니다.',
              style: TextStyle(color: Colors.grey, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              '식단 플랜을 생성하고 활성화하면\n예상 식재료 비용을 확인할 수 있습니다.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Main body — budget limit + date-grouped cost list
// ---------------------------------------------------------------------------

class _BudgetBody extends ConsumerWidget {
  final String planId;

  const _BudgetBody({required this.planId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetLimitAsync = ref.watch(dailyBudgetLimitProvider);
    final dailyCostsAsync = ref.watch(dailyMealCostsProvider(planId));

    return dailyCostsAsync.when(
      data: (dailyCosts) {
        final sortedDates = dailyCosts.keys.toList()..sort();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Budget limit tile
            _BudgetLimitTile(budgetLimitAsync: budgetLimitAsync),
            const SizedBox(height: 16),

            if (sortedDates.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 32),
                child: Center(
                  child: Text(
                    '등록된 식사 계획이 없습니다.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              )
            else
              ...sortedDates.map((dateKey) {
                final mealCosts = dailyCosts[dateKey]!;
                final dayTotal = mealCosts.fold(
                    0.0, (sum, mc) => sum + mc.mealTotalCost);
                final limit = budgetLimitAsync.valueOrNull ?? 0.0;
                final isOverBudget = limit > 0 && dayTotal > limit;

                return _DateGroup(
                  dateKey: dateKey,
                  mealCosts: mealCosts,
                  dayTotal: dayTotal,
                  isOverBudget: isOverBudget,
                  budgetLimit: limit,
                );
              }),
          ],
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) {
        print('[budget/body] ${e.runtimeType}: Failed to load daily costs for plan $planId: $e');
        return Center(child: Text('비용 계산 오류: $e'));
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Budget limit tile
// ---------------------------------------------------------------------------

class _BudgetLimitTile extends ConsumerWidget {
  final AsyncValue<double> budgetLimitAsync;

  const _BudgetLimitTile({required this.budgetLimitAsync});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final limit = budgetLimitAsync.valueOrNull ?? 0.0;

    return Card(
      child: ListTile(
        leading: const Icon(Icons.account_balance_wallet_outlined),
        title: const Text('일별 예산 한도'),
        trailing: Text(
          limit == 0
              ? '한도 없음'
              : '${limit.toStringAsFixed(0)}원',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: limit == 0
                ? Colors.grey
                : Theme.of(context).colorScheme.primary,
          ),
        ),
        onTap: () => _showBudgetLimitDialog(context, ref, limit),
      ),
    );
  }

  void _showBudgetLimitDialog(
      BuildContext context, WidgetRef ref, double currentLimit) {
    final controller = TextEditingController(
      text: currentLimit == 0 ? '' : currentLimit.toStringAsFixed(0),
    );

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('일별 예산 한도 설정'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: '한도 금액 (원)',
            hintText: '0 = 한도 없음',
            suffixText: '원',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () async {
              final text = controller.text.trim();
              final value = text.isEmpty ? 0.0 : double.tryParse(text) ?? 0.0;
              await ref
                  .read(budgetNotifierProvider.notifier)
                  .setDailyBudgetLimit(value);
              if (ctx.mounted) {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('예산 한도가 설정되었습니다.')),
                );
                print('[budget/limitDialog] Budget limit set to ${value.toStringAsFixed(0)} KRW');
              }
            },
            child: const Text('저장'),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Date group section
// ---------------------------------------------------------------------------

class _DateGroup extends StatelessWidget {
  final String dateKey;
  final List<dynamic> mealCosts;
  final double dayTotal;
  final bool isOverBudget;
  final double budgetLimit;

  const _DateGroup({
    required this.dateKey,
    required this.mealCosts,
    required this.dayTotal,
    required this.isOverBudget,
    required this.budgetLimit,
  });

  String _formatDateKey(String dateKey) {
    final parts = dateKey.split('-');
    if (parts.length != 3) return dateKey;
    return '${parts[0]}년 ${parts[1]}월 ${parts[2]}일';
  }

  @override
  Widget build(BuildContext context) {
    final overAmount = budgetLimit > 0 ? dayTotal - budgetLimit : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Date header row
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              Text(
                _formatDateKey(dateKey),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(width: 8),
              Text(
                '${dayTotal.toStringAsFixed(0)}원',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: isOverBudget ? Colors.red : null,
                    ),
              ),
              if (isOverBudget) ...[
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(4),
                    border:
                        Border.all(color: Colors.red.shade300, width: 0.8),
                  ),
                  child: Text(
                    '예산 초과 (${overAmount.toStringAsFixed(0)}원 초과)',
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.red.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        // Meal type expansion tiles
        ...mealCosts.map<Widget>((mc) => _MealTypeExpansionTile(mealCost: mc)),
        const Divider(),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Meal type expansion tile
// ---------------------------------------------------------------------------

class _MealTypeExpansionTile extends StatelessWidget {
  final dynamic mealCost;

  const _MealTypeExpansionTile({required this.mealCost});

  String _mealTypeLabel(String mealType) {
    switch (mealType) {
      case 'breakfast':
        return '아침';
      case 'lunch':
        return '점심';
      case 'dinner':
        return '저녁';
      case 'snack':
        return '간식';
      default:
        return mealType;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Row(
        children: [
          Text(
            _mealTypeLabel(mealCost.mealType as String),
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          const Spacer(),
          Text(
            '${(mealCost.mealTotalCost as double).toStringAsFixed(0)}원',
            style: const TextStyle(
                fontWeight: FontWeight.w500, color: Colors.grey),
          ),
        ],
      ),
      children: [
        ...(mealCost.entries as List).map<Widget>((rc) =>
            _RecipeCostTile(recipeCost: rc)),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Recipe cost tile inside expansion
// ---------------------------------------------------------------------------

class _RecipeCostTile extends StatelessWidget {
  final dynamic recipeCost;

  const _RecipeCostTile({required this.recipeCost});

  @override
  Widget build(BuildContext context) {
    final name = recipeCost.recipeName as String;
    final totalCost = recipeCost.totalCost as double;
    final hasEstimated = recipeCost.hasEstimated as bool;
    final recipeId = recipeCost.recipeId as String;

    return ListTile(
      contentPadding: const EdgeInsets.only(left: 16, right: 16),
      title: Text(name.isEmpty ? '알 수 없는 레시피' : name,
          style: const TextStyle(fontSize: 13)),
      subtitle: hasEstimated
          ? const Text('* 추정값 포함',
              style: TextStyle(fontSize: 11, color: Colors.orange))
          : null,
      trailing: Text(
        totalCost == 0
            ? '가격 정보 없음'
            : '${totalCost.toStringAsFixed(0)}원',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: totalCost == 0 ? Colors.grey : null,
        ),
      ),
      onTap: () {
        print('[budget/screen] Opening detail sheet for recipe $recipeId ("$name")');
        showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => BudgetDetailSheet(
            recipeId: recipeId,
            recipeName: name.isEmpty ? '레시피' : name,
          ),
        );
      },
    );
  }
}
