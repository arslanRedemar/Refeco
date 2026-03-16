import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/shopping_item.dart';
import '../providers/shopping_list_providers.dart';

/// Formats [amount] (KRW) as a won string, e.g. `₩12,300`.
String _formatWon(double amount) {
  final intVal = amount.round();
  final s = intVal.abs().toString();
  final buf = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return '₩$buf';
}

/// Displays the aggregated shopping list derived from all active meal plans.
///
/// The screen shows:
/// - A [SwitchListTile] at the top to toggle "fridge-only" mode.
/// - A "To Buy" section listing ingredients not yet in the fridge.
/// - A collapsible "In Fridge" [ExpansionTile] listing available ingredients.
class ShoppingListScreen extends ConsumerWidget {
  const ShoppingListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fridgeOnlyAsync = ref.watch(fridgeOnlyModeProvider);
    final shoppingAsync = ref.watch(shoppingListProvider);

    final fridgeOnly = fridgeOnlyAsync.valueOrNull ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('구매 목록'),
      ),
      body: Column(
        children: [
          // Fridge-only mode toggle — always visible at the top.
          SwitchListTile(
            title: const Text('냉장고 재료만 사용'),
            subtitle: const Text(
              '활성화하면 보유한 재료로만 레시피를 추천합니다.',
            ),
            value: fridgeOnly,
            onChanged: fridgeOnlyAsync.isLoading
                ? null
                : (_) => ref
                    .read(shoppingListNotifierProvider.notifier)
                    .toggleFridgeOnlyMode(),
          ),
          const Divider(height: 1),
          // Shopping list body.
          Expanded(
            child: shoppingAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (error, _) =>
                  Center(child: Text('오류: $error')),
              data: (items) => _ShoppingListBody(items: items),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _ShoppingListBody
// ---------------------------------------------------------------------------

/// Renders the main body of the shopping list screen once data is available.
class _ShoppingListBody extends StatelessWidget {
  final List<ShoppingItem> items;

  const _ShoppingListBody({required this.items});

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(
        child: Text('활성 식단 플랜이 없습니다.'),
      );
    }

    final toBuy = items.where((i) => !i.inFridge).toList();
    final inFridge = items.where((i) => i.inFridge).toList();

    return ListView(
      children: [
        // ── To Buy section ──────────────────────────────────────────────
        _SectionHeader(label: '구매 필요 (${toBuy.length}개)'),
        if (toBuy.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Text('모든 재료가 준비되어 있습니다! 🎉'),
            ),
          )
        else ...[
          ...toBuy.map(
            (item) => _ShoppingItemTile(
              item: item,
              leading: const Icon(Icons.shopping_cart,
                  color: Colors.red),
            ),
          ),
          _TotalCostCard(items: toBuy),
        ],

        // ── In Fridge section ───────────────────────────────────────────
        if (inFridge.isNotEmpty)
          ExpansionTile(
            initiallyExpanded: false,
            title: Text('보유 중 (${inFridge.length}개)'),
            children: inFridge
                .map(
                  (item) => _ShoppingItemTile(
                    item: item,
                    leading: const Icon(Icons.check_circle,
                        color: Colors.green),
                  ),
                )
                .toList(),
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// _SectionHeader
// ---------------------------------------------------------------------------

/// A simple sticky-style section header with a coloured background.
class _SectionHeader extends StatelessWidget {
  final String label;

  const _SectionHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Theme.of(context).colorScheme.surfaceContainerLow,
      width: double.infinity,
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _ShoppingItemTile
// ---------------------------------------------------------------------------

/// A [ListTile] that renders a single [ShoppingItem].
class _ShoppingItemTile extends StatelessWidget {
  final ShoppingItem item;
  final Widget leading;

  const _ShoppingItemTile({
    required this.item,
    required this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final quantity = item.requiredQuantity % 1 == 0
        ? item.requiredQuantity.toInt().toString()
        : item.requiredQuantity.toStringAsFixed(1);

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      leading: leading,
      title: Text(item.ingredientName),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$quantity ${item.unit}',
            style: textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w500,
            ),
          ),
          if (item.estimatedCost != null) ...[
            const SizedBox(height: 2),
            Text(
              item.isEstimated
                  ? '~${_formatWon(item.estimatedCost!)}'
                  : _formatWon(item.estimatedCost!),
              style: textTheme.bodySmall?.copyWith(
                color: item.isEstimated
                    ? colorScheme.outline
                    : colorScheme.primary,
                fontSize: 11,
              ),
            ),
          ],
        ],
      ),
      subtitle: Text(
        '필요한 레시피: ${item.recipeNames.join(', ')}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _TotalCostCard
// ---------------------------------------------------------------------------

/// Displays the estimated total cost for a list of [ShoppingItem]s.
///
/// Shown at the bottom of the "구매 필요" section. Hidden when none of the
/// items carry a non-null [ShoppingItem.estimatedCost].
class _TotalCostCard extends StatelessWidget {
  final List<ShoppingItem> items;

  const _TotalCostCard({required this.items});

  @override
  Widget build(BuildContext context) {
    double total = 0;
    bool hasEstimated = false;
    bool allNull = true;

    for (final item in items) {
      if (item.estimatedCost != null) {
        total += item.estimatedCost!;
        allNull = false;
        if (item.isEstimated) hasEstimated = true;
      }
    }

    if (allNull) return const SizedBox.shrink();

    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colorScheme.primaryContainer,
        ),
      ),
      child: Row(
        children: [
          Icon(Icons.receipt_long_outlined,
              size: 18, color: colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '예상 구매 총액',
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                if (hasEstimated)
                  Text(
                    '* 가격 데이터 없는 항목은 추정값(500원/100g) 적용',
                    style: textTheme.labelSmall?.copyWith(
                      color: colorScheme.outline,
                      fontSize: 10,
                    ),
                  ),
              ],
            ),
          ),
          Text(
            hasEstimated
                ? '~${_formatWon(total)}'
                : _formatWon(total),
            style: textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: colorScheme.primary,
            ),
          ),
        ],
      ),
    );
  }
}
