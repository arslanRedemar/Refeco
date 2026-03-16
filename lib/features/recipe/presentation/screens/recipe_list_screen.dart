import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../health_profile/presentation/providers/master_data_providers.dart';
import '../../domain/entities/recipe.dart';
import '../providers/recipe_providers.dart';

class RecipeListScreen extends ConsumerStatefulWidget {
  const RecipeListScreen({super.key});

  @override
  ConsumerState<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends ConsumerState<RecipeListScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();
  Timer? _searchDebounce;

  static const _mealTypes = ['all', 'breakfast', 'lunch', 'dinner', 'snack'];
  static const _mealTypeLabels = {
    'all': '전체 끼니',
    'breakfast': '아침',
    'lunch': '점심',
    'dinner': '저녁',
    'snack': '간식',
  };
  static const _availableTags = [
    '저염식',
    '채식',
    '비건',
    '할랄',
    '고단백',
    '저칼로리',
    '저지방',
    '글루텐프리',
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _searchDebounce?.cancel();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      ref.read(recipePageNotifierProvider.notifier).loadMore();
    }
  }

  void _onSearchChanged(String query) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 400), () {
      ref.read(recipePageNotifierProvider.notifier).updateSearchFilter(query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pageState = ref.watch(recipePageNotifierProvider);
    final notifier = ref.read(recipePageNotifierProvider.notifier);
    final displayRecipes = pageState.displayRecipes;

    return Scaffold(
      appBar: AppBar(
        title: const Text('레시피'),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.sort),
            tooltip: '정렬',
            onSelected: notifier.updateSortBy,
            itemBuilder: (_) => [
              CheckedPopupMenuItem(
                value: 'default',
                checked: pageState.sortBy == 'default',
                child: const Text('기본순'),
              ),
              CheckedPopupMenuItem(
                value: 'time',
                checked: pageState.sortBy == 'time',
                child: const Text('조리시간 짧은 순'),
              ),
              CheckedPopupMenuItem(
                value: 'calories',
                checked: pageState.sortBy == 'calories',
                child: const Text('칼로리 낮은 순'),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.recommend),
            tooltip: '추천',
            onPressed: () => context.push('/recipes/recommend'),
          ),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.push('/recipes/add'),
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
                  controller: _searchController,
                  decoration: const InputDecoration(
                    hintText: '레시피 검색',
                    prefixIcon: Icon(Icons.search),
                    isDense: true,
                  ),
                  onChanged: _onSearchChanged,
                ),
                const SizedBox(height: 8),
                // 카테고리 필터 (DB)
                ref.watch(recipeCategoriesProvider).when(
                      data: (cats) => _buildCategoryFilter(
                          ['all', ...cats], pageState, notifier),
                      loading: () => const SizedBox(
                          height: 36,
                          child: Center(
                              child: SizedBox(
                                  height: 16,
                                  width: 16,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2)))),
                      error: (_, __) => _buildCategoryFilter(
                          ['all', '한식', '양식', '중식', '일식', '기타'],
                          pageState,
                          notifier),
                    ),
                const SizedBox(height: 6),
                // 식사 유형 필터
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _mealTypes.map((type) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _FilterChip(
                          label: _mealTypeLabels[type]!,
                          selected: pageState.mealType == type,
                          color: AppColors.secondary,
                          onTap: () => notifier.updateMealTypeFilter(type),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 6),
                // 태그 필터 (다중 선택, 메모리 필터)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _availableTags.map((tag) {
                      final selected = pageState.tags.contains(tag);
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(tag,
                              style: const TextStyle(fontSize: 12)),
                          selected: selected,
                          visualDensity: VisualDensity.compact,
                          onSelected: (on) {
                            final newTags = on
                                ? [...pageState.tags, tag]
                                : pageState.tags
                                    .where((t) => t != tag)
                                    .toList();
                            notifier.updateTagsFilter(newTags);
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          // ── 목록 ─────────────────────────────────────────────
          Expanded(
            child: _buildRecipeList(displayRecipes, pageState),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryFilter(
    List<String> cats,
    RecipePageState pageState,
    RecipePageNotifier notifier,
  ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: cats.map((cat) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: _FilterChip(
              label: cat == 'all' ? '전체' : cat,
              selected: pageState.category == cat,
              onTap: () => notifier.updateCategoryFilter(cat),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRecipeList(List<Recipe> displayRecipes, RecipePageState pageState) {
    // 첫 로드 중 (아직 데이터 없음)
    if (pageState.isLoadingMore && displayRecipes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (displayRecipes.isEmpty && !pageState.isLoadingMore) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant_menu_outlined, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text('레시피가 없습니다.', style: TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      // 로딩 중이면 마지막에 인디케이터 아이템 추가
      itemCount: displayRecipes.length + (pageState.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == displayRecipes.length) {
          // 하단 로딩 인디케이터
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        }
        return _RecipeCard(recipe: displayRecipes[index]);
      },
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color color;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? color : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: selected ? color : AppColors.muted),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.secondary,
            fontSize: 12,
            fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  final Recipe recipe;

  const _RecipeCard({required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => context.push('/recipes/${recipe.id}'),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.restaurant,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(recipe.name,
                              style:
                                  Theme.of(context).textTheme.titleSmall),
                        ),
                        if (recipe.isUserCreated)
                          const Tooltip(
                            message: '내가 만든 레시피',
                            child: Icon(Icons.person,
                                size: 14, color: AppColors.accent),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        _Chip(recipe.category),
                        const SizedBox(width: 8),
                        _Chip(recipe.mealTypeLabel),
                        const SizedBox(width: 8),
                        _Chip('${recipe.cookingTimeMinutes}분'),
                      ],
                    ),
                    if (recipe.nutritionInfo != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        '${recipe.nutritionInfo!.calories.toStringAsFixed(0)} kcal',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: AppColors.secondary),
                      ),
                    ],
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;

  const _Chip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(label, style: const TextStyle(fontSize: 11)),
    );
  }
}
