import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/budget_providers.dart';

/// Screen for viewing and editing per-ingredient price data.
///
/// Shows the merged list of builtin defaults and user-defined overrides.
/// Users can tap any item to open a price-edit dialog, or use the
/// AppBar action to reset all overrides at once.
class PriceSettingsScreen extends ConsumerStatefulWidget {
  const PriceSettingsScreen({super.key});

  @override
  ConsumerState<PriceSettingsScreen> createState() =>
      _PriceSettingsScreenState();
}

class _PriceSettingsScreenState extends ConsumerState<PriceSettingsScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final pricesAsync = ref.watch(ingredientPricesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('식재료 가격 설정'),
        actions: [
          IconButton(
            icon: const Icon(Icons.restore_outlined),
            tooltip: '전체 초기화',
            onPressed: () => _confirmResetAll(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: '재료명 검색...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() => _searchQuery = ''),
                      )
                    : null,
              ),
              onChanged: (value) => setState(() => _searchQuery = value.trim()),
            ),
          ),
          // Price list
          Expanded(
            child: pricesAsync.when(
              data: (prices) {
                final filtered = _searchQuery.isEmpty
                    ? prices
                    : prices
                        .where((p) =>
                            p.ingredientName.contains(_searchQuery))
                        .toList();

                // Sort: user-defined first, then alphabetically.
                filtered.sort((a, b) {
                  if (a.isUserDefined && !b.isUserDefined) return -1;
                  if (!a.isUserDefined && b.isUserDefined) return 1;
                  return a.ingredientName.compareTo(b.ingredientName);
                });

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('검색 결과가 없습니다.',
                        style: TextStyle(color: Colors.grey)),
                  );
                }

                return ListView.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) =>
                      const Divider(height: 1, indent: 16, endIndent: 16),
                  itemBuilder: (context, index) {
                    final price = filtered[index];
                    return ListTile(
                      title: Row(
                        children: [
                          Text(price.ingredientName),
                          if (price.isUserDefined) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 1),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primaryContainer,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                '수정됨',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onPrimaryContainer,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      subtitle: Text(
                        '${price.unitSize.toStringAsFixed(0)}${price.unit}당',
                        style: const TextStyle(fontSize: 12),
                      ),
                      trailing: Text(
                        '${price.pricePerUnit.toStringAsFixed(0)}원',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      onTap: () => _showPriceEditDialog(
                        context,
                        ingredientName: price.ingredientName,
                        currentPrice: price.pricePerUnit,
                        unit: price.unit,
                        unitSize: price.unitSize,
                        isUserDefined: price.isUserDefined,
                      ),
                    );
                  },
                );
              },
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, _) {
                print('[budget/priceSettings] ${e.runtimeType}: Failed to load prices: $e');
                return Center(child: Text('오류: $e'));
              },
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Dialogs
  // ---------------------------------------------------------------------------

  void _showPriceEditDialog(
    BuildContext context, {
    required String ingredientName,
    required double currentPrice,
    required String unit,
    required double unitSize,
    required bool isUserDefined,
  }) {
    final controller = TextEditingController(
      text: currentPrice.toStringAsFixed(0),
    );

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ingredientName),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${unitSize.toStringAsFixed(0)}$unit당 가격 (원)',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                suffixText: '원',
                border: const OutlineInputBorder(),
                hintText: '가격 입력',
              ),
              autofocus: true,
            ),
          ],
        ),
        actions: [
          if (isUserDefined)
            TextButton(
              onPressed: () async {
                Navigator.of(ctx).pop();
                await ref
                    .read(budgetNotifierProvider.notifier)
                    .resetUserPrice(ingredientName);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('기본값으로 초기화되었습니다.')),
                  );
                  print('[budget/priceEdit] Price reset to default for "$ingredientName"');
                }
              },
              child: const Text('초기화'),
            ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () async {
              final text = controller.text.trim();
              final value = double.tryParse(text);
              if (value == null || value < 0) {
                print('[budget/priceEdit] Validation failed: invalid price input "$text" for "$ingredientName"');
                ScaffoldMessenger.of(ctx).showSnackBar(
                  const SnackBar(content: Text('올바른 가격을 입력해주세요.')),
                );
                return;
              }
              await ref
                  .read(budgetNotifierProvider.notifier)
                  .upsertUserPrice(
                    ingredientName: ingredientName,
                    pricePerUnit: value,
                    unit: unit,
                    unitSize: unitSize,
                  );
              if (ctx.mounted) {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('가격이 저장되었습니다.')),
                );
                print('[budget/priceEdit] Price saved for "$ingredientName": ${value.toStringAsFixed(0)} KRW');
              }
            },
            child: const Text('저장'),
          ),
        ],
      ),
    );
  }

  void _confirmResetAll(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('전체 초기화'),
        content:
            const Text('모든 수정된 가격을 기본값으로 초기화하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('취소'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await ref
                  .read(budgetNotifierProvider.notifier)
                  .resetAllUserPrices();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                      content: Text('기본값으로 초기화되었습니다.')),
                );
                print('[budget/priceSettings] All user-defined prices reset to defaults');
              }
            },
            child: const Text('초기화'),
          ),
        ],
      ),
    );
  }
}
