import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../providers/fridge_providers.dart';

class FridgeItemDetailScreen extends ConsumerWidget {
  final String itemId;

  const FridgeItemDetailScreen({super.key, required this.itemId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final itemsAsync = ref.watch(fridgeItemsProvider);
    final dateFormat = DateFormat('yyyy년 MM월 dd일');

    return itemsAsync.when(
      data: (items) {
        final item = items.where((i) => i.id == itemId).firstOrNull;
        if (item == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('재료 상세')),
            body: const Center(child: Text('재료를 찾을 수 없습니다.')),
          );
        }

        final ingredient = item.ingredient;

        return Scaffold(
          appBar: AppBar(
            title: Text(ingredient?.name ?? '재료 상세'),
            actions: [
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () async {
                  final ingredientName = ingredient?.name ?? '이 재료';
                  final confirmed = await showDeleteConfirmDialog(
                    context,
                    title: '재료 삭제',
                    content: '$ingredientName을(를) 삭제하시겠습니까?',
                  );

                  if (confirmed && context.mounted) {
                    try {
                      await ref
                          .read(fridgeNotifierProvider.notifier)
                          .deleteItem(itemId);
                      debugPrint(
                          '[ReFeco][Fridge] ✓ deleteItem (detail): $ingredientName ($itemId)');
                      if (context.mounted) context.pop();
                    } catch (e) {
                      debugPrint(
                          '[ReFeco][Fridge] ✗ deleteItem (detail) failed: $ingredientName $e');
                    }
                  }
                },
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Ingredient image — network image when available, icon fallback otherwise
              if (ingredient?.imageUrl != null &&
                  ingredient!.imageUrl!.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      ingredient.imageUrl!,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 180,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.kitchen,
                            size: 64, color: AppColors.muted),
                      ),
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child:
                          Icon(Icons.kitchen, size: 64, color: AppColors.muted),
                    ),
                  ),
                ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('재료 정보',
                          style: Theme.of(context).textTheme.titleMedium),
                      const Divider(),
                      _InfoRow('분류', ingredient?.category ?? '-'),
                      _InfoRow('수량', '${item.quantity} ${item.unit}'),
                      _InfoRow('보관 위치', item.storageLocationLabel),
                      if (item.expirationDate != null)
                        _InfoRow(
                          '유통기한',
                          dateFormat.format(item.expirationDate!),
                          valueColor: item.isExpiringSoon ? AppColors.accent : null,
                        ),
                      _InfoRow('추가일', dateFormat.format(item.addedAt)),
                    ],
                  ),
                ),
              ),
              if (ingredient != null) ...[
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('100g당 영양 정보',
                            style: Theme.of(context).textTheme.titleMedium),
                        const Divider(),
                        _InfoRow('칼로리', '${ingredient.caloriesPer100g.toStringAsFixed(1)} kcal'),
                        _InfoRow('탄수화물', '${ingredient.carbohydratesPer100g.toStringAsFixed(1)} g'),
                        _InfoRow('단백질', '${ingredient.proteinPer100g.toStringAsFixed(1)} g'),
                        _InfoRow('지방', '${ingredient.fatPer100g.toStringAsFixed(1)} g'),
                        _InfoRow('식이섬유', '${ingredient.fiberPer100g.toStringAsFixed(1)} g'),
                        _InfoRow('나트륨', '${ingredient.sodiumPer100g.toStringAsFixed(1)} mg'),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, s) =>
          Scaffold(body: Center(child: Text('오류: $e'))),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow(this.label, this.value, {this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(value,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: valueColor,
              )),
        ],
      ),
    );
  }
}
