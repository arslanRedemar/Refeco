import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../../domain/entities/fridge_item.dart';
import '../../domain/entities/fridge_leftover.dart';
import '../providers/fridge_providers.dart';

class FridgeScreen extends ConsumerStatefulWidget {
  const FridgeScreen({super.key});

  @override
  ConsumerState<FridgeScreen> createState() => _FridgeScreenState();
}

class _FridgeScreenState extends ConsumerState<FridgeScreen> {
  String _searchQuery = '';
  String _locationFilter = 'all'; // all / refrigerator / freezer / room_temp
  String _sortBy = 'expiry'; // expiry | name | addedAt | quantity

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(fridgeItemsProvider);
    final leftoversAsync = ref.watch(fridgeLeftoversProvider);

    final expiredItems = ref.watch(expiredItemsProvider);
    final hasExpired = expiredItems.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text('냉장고'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            tooltip: '정렬',
            onSelected: (v) => setState(() => _sortBy = v),
            itemBuilder: (_) => [
              CheckedPopupMenuItem(
                value: 'expiry',
                checked: _sortBy == 'expiry',
                child: const Text('유통기한 임박순'),
              ),
              CheckedPopupMenuItem(
                value: 'name',
                checked: _sortBy == 'name',
                child: const Text('이름순'),
              ),
              CheckedPopupMenuItem(
                value: 'addedAt',
                checked: _sortBy == 'addedAt',
                child: const Text('추가일 최신순'),
              ),
              CheckedPopupMenuItem(
                value: 'quantity',
                checked: _sortBy == 'quantity',
                child: const Text('수량 많은 순'),
              ),
            ],
          ),
          if (hasExpired)
            IconButton(
              icon: const Icon(Icons.delete_sweep_outlined),
              tooltip: '만료 재료 일괄 삭제',
              onPressed: () async {
                final count = expiredItems.length;
                debugPrint(
                    '[ReFeco][Fridge] Bulk delete initiated: $count expired items');
                final confirmed = await showDeleteConfirmDialog(
                  context,
                  title: '만료 재료 삭제',
                  content: '만료된 재료 $count개를 모두 삭제하시겠습니까?',
                  confirmLabel: '삭제',
                );
                if (confirmed && context.mounted) {
                  try {
                    final deleted = await ref
                        .read(fridgeNotifierProvider.notifier)
                        .deleteExpiredItems();
                    debugPrint(
                        '[ReFeco][Fridge] ✓ Bulk delete: $deleted개 만료 재료 삭제 완료');
                    if (context.mounted) {
                      showSuccessSnackBar(context, '$deleted개 재료가 삭제되었습니다.');
                    }
                  } catch (e) {
                    debugPrint('[ReFeco][Fridge] ✗ Bulk delete failed: $e');
                  }
                }
              },
            ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/fridge/add'),
          ),
        ],
      ),
      body: Column(
        children: [
          // ── 검색 + 필터 ──────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(
                    hintText: '재료 검색',
                    prefixIcon: Icon(Icons.search),
                    isDense: true,
                  ),
                  onChanged: (v) => setState(() => _searchQuery = v),
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChip(
                        label: '전체',
                        selected: _locationFilter == 'all',
                        onTap: () => setState(() => _locationFilter = 'all'),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '냉장',
                        selected: _locationFilter == 'refrigerator',
                        onTap: () => setState(
                            () => _locationFilter = 'refrigerator'),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '냉동',
                        selected: _locationFilter == 'freezer',
                        onTap: () =>
                            setState(() => _locationFilter = 'freezer'),
                      ),
                      const SizedBox(width: 8),
                      _FilterChip(
                        label: '실온',
                        selected: _locationFilter == 'room_temp',
                        onTap: () =>
                            setState(() => _locationFilter = 'room_temp'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // ── 목록 ─────────────────────────────────────────────
          Expanded(
            child: itemsAsync.when(
              data: (allItems) {
                // 검색 + 필터 + 정렬 적용
                var items = allItems.where((item) {
                  final name = item.ingredient?.name ?? '';
                  final matchSearch = _searchQuery.isEmpty ||
                      name
                          .toLowerCase()
                          .contains(_searchQuery.toLowerCase());
                  final matchLocation = _locationFilter == 'all' ||
                      item.storageLocation == _locationFilter;
                  return matchSearch && matchLocation;
                }).toList();

                // 정렬 적용
                switch (_sortBy) {
                  case 'name':
                    items.sort((a, b) =>
                        (a.ingredient?.name ?? '').compareTo(
                            b.ingredient?.name ?? ''));
                  case 'addedAt':
                    items.sort(
                        (a, b) => b.addedAt.compareTo(a.addedAt));
                  case 'quantity':
                    items.sort(
                        (a, b) => b.quantity.compareTo(a.quantity));
                  default: // 'expiry': null 마지막, 날짜 오름차순
                    items.sort((a, b) {
                      if (a.expirationDate == null &&
                          b.expirationDate == null) {
                        return 0;
                      }
                      if (a.expirationDate == null) { return 1; }
                      if (b.expirationDate == null) { return -1; }
                      return a.expirationDate!
                          .compareTo(b.expirationDate!);
                    });
                }

                // 남은음식·반찬 목록 (필터 적용)
                final leftovers = leftoversAsync.valueOrNull ?? [];
                final filteredLeftovers = leftovers.where((lo) {
                  final matchSearch = _searchQuery.isEmpty ||
                      lo.name
                          .toLowerCase()
                          .contains(_searchQuery.toLowerCase());
                  final matchLocation = _locationFilter == 'all' ||
                      lo.storageLocation == _locationFilter;
                  return matchSearch && matchLocation;
                }).toList();

                final isEmpty =
                    items.isEmpty && filteredLeftovers.isEmpty;

                if (isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.kitchen_outlined,
                            size: 64, color: Colors.grey),
                        const SizedBox(height: 16),
                        Text(
                          _searchQuery.isNotEmpty ||
                                  _locationFilter != 'all'
                              ? '검색 결과가 없습니다.'
                              : '냉장고가 비어있습니다.',
                          style: const TextStyle(color: Colors.grey),
                        ),
                        if (_searchQuery.isEmpty &&
                            _locationFilter == 'all')
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text('재료를 추가해보세요.',
                                style: TextStyle(
                                    color: Colors.grey, fontSize: 12)),
                          ),
                      ],
                    ),
                  );
                }

                final expiring =
                    items.where((i) => i.isExpiringSoon).toList();
                final normal =
                    items.where((i) => !i.isExpiringSoon).toList();

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (expiring.isNotEmpty) ...[
                      _SectionHeader(
                        title: '유통기한 임박 (${expiring.length})',
                        color: AppColors.accent,
                      ),
                      ...expiring
                          .map((item) => _FridgeItemCard(item: item)),
                      const SizedBox(height: 16),
                    ],
                    if (filteredLeftovers.isNotEmpty) ...[
                      _SectionHeader(
                        title:
                            '남은음식·반찬 (${filteredLeftovers.length})',
                        color: Colors.teal,
                      ),
                      ...filteredLeftovers.map(
                          (lo) => _LeftoverCard(leftover: lo)),
                      const SizedBox(height: 16),
                    ],
                    if (normal.isNotEmpty) ...[
                      _SectionHeader(
                          title: '재료 목록 (${normal.length})'),
                      ...normal
                          .map((item) => _FridgeItemCard(item: item)),
                    ],
                  ],
                );
              },
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, s) => Center(child: Text('오류: $e')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/fridge/add'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.muted,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.secondary,
            fontSize: 12,
            fontWeight:
                selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final Color? color;

  const _SectionHeader({required this.title, this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }
}

class _FridgeItemCard extends ConsumerWidget {
  final FridgeItem item;

  const _FridgeItemCard({required this.item});

  /// Builds the leading widget: network image when imageUrl exists, icon fallback otherwise.
  Widget _buildLeadingImage(ThemeData theme) {
    final imageUrl = item.ingredient?.imageUrl;
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          imageUrl,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _iconAvatar(theme),
        ),
      );
    }
    return _iconAvatar(theme);
  }

  /// Fallback CircleAvatar with a kitchen icon, tinted by expiry status.
  Widget _iconAvatar(ThemeData theme) {
    return CircleAvatar(
      backgroundColor: item.isExpiringSoon
          ? AppColors.muted
          : theme.colorScheme.primaryContainer,
      child: Icon(
        Icons.food_bank,
        color: item.isExpiringSoon
            ? AppColors.accent
            : theme.colorScheme.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final ingredientName = item.ingredient?.name ?? '알 수 없음';
    final dateFormat = DateFormat('yyyy.MM.dd');

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: _buildLeadingImage(theme),
        title: Text(ingredientName),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                '${item.quantity} ${item.unit} · ${item.storageLocationLabel}'),
            if (item.expirationDate != null)
              Text(
                '유통기한: ${dateFormat.format(item.expirationDate!)}',
                style: TextStyle(
                  color: item.isExpiringSoon
                      ? AppColors.accent
                      : AppColors.secondary,
                  fontSize: 12,
                ),
              ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            if (value == 'delete') {
              final confirmed = await showDeleteConfirmDialog(
                context,
                title: '재료 삭제',
                content: '$ingredientName을(를) 삭제하시겠습니까?',
              );
              if (confirmed && context.mounted) {
                try {
                  await ref
                      .read(fridgeNotifierProvider.notifier)
                      .deleteItem(item.id);
                  debugPrint(
                      '[ReFeco][Fridge] ✓ deleteItem: $ingredientName (${item.id})');
                  if (context.mounted) {
                    showSuccessSnackBar(
                        context, '$ingredientName이(가) 삭제되었습니다.');
                  }
                } catch (e) {
                  debugPrint(
                      '[ReFeco][Fridge] ✗ deleteItem failed: $ingredientName $e');
                }
              }
            } else if (value == 'detail') {
              context.push('/fridge/${item.id}');
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'detail', child: Text('상세 보기')),
            const PopupMenuItem(value: 'delete', child: Text('삭제')),
          ],
        ),
        onTap: () => context.push('/fridge/${item.id}'),
      ),
    );
  }
}

// ── 남은음식·반찬 카드 ─────────────────────────────────────────────────────────

class _LeftoverCard extends ConsumerWidget {
  final FridgeLeftover leftover;

  const _LeftoverCard({required this.leftover});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final dateFormat = DateFormat('yyyy.MM.dd');

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: leftover.isExpiringSoon
              ? AppColors.muted
              : Colors.teal.shade100,
          child: Icon(
            Icons.rice_bowl_outlined,
            color: leftover.isExpiringSoon
                ? AppColors.accent
                : Colors.teal.shade700,
          ),
        ),
        title: Text(leftover.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
                '${leftover.quantity} ${leftover.unit} · ${leftover.storageLocationLabel}'),
            if (leftover.expirationDate != null)
              Text(
                '유통기한: ${dateFormat.format(leftover.expirationDate!)}',
                style: TextStyle(
                  color: leftover.isExpiringSoon
                      ? AppColors.accent
                      : AppColors.secondary,
                  fontSize: 12,
                ),
              ),
            if (leftover.manualCalories != null)
              Text(
                '${leftover.manualCalories!.toStringAsFixed(0)} kcal',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.secondary,
                ),
              ),
          ],
        ),
        trailing: PopupMenuButton<String>(
          onSelected: (value) async {
            if (value == 'delete') {
              final confirmed = await showDeleteConfirmDialog(
                context,
                title: '삭제',
                content: '${leftover.name}을(를) 삭제하시겠습니까?',
              );
              if (confirmed && context.mounted) {
                await ref
                    .read(fridgeNotifierProvider.notifier)
                    .deleteLeftover(leftover.id);
              }
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'delete', child: Text('삭제')),
          ],
        ),
        onTap: leftover.linkedRecipeId != null
            ? () => context.push('/recipes/${leftover.linkedRecipeId}')
            : null,
      ),
    );
  }
}
