import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../data/repositories/fridge_repository_impl.dart';
import '../../domain/entities/fridge_item.dart';
import '../../domain/entities/fridge_leftover.dart';
import '../../domain/entities/ingredient.dart';
import '../../domain/repositories/fridge_repository.dart';
import '../../domain/usecases/add_fridge_item.dart';
import '../../domain/usecases/get_all_fridge_items.dart';
import '../../domain/usecases/get_expiring_items.dart';

part 'fridge_providers.g.dart';

@riverpod
FridgeRepository fridgeRepository(FridgeRepositoryRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return FridgeRepositoryImpl(db.fridgeDao, db.fridgeLeftoverDao, db.ingredientDao);
}

@riverpod
Stream<List<FridgeItem>> fridgeItems(FridgeItemsRef ref) {
  final repo = ref.watch(fridgeRepositoryProvider);
  return GetAllFridgeItems(repo).execute();
}

@riverpod
Future<List<FridgeItem>> expiringItems(ExpiringItemsRef ref) {
  final repo = ref.watch(fridgeRepositoryProvider);
  return GetExpiringItems(repo).execute(withinDays: 3);
}

@riverpod
List<FridgeItem> expiredItems(ExpiredItemsRef ref) {
  final allItems = ref.watch(fridgeItemsProvider).valueOrNull ?? [];
  return allItems.where((item) => item.isExpired).toList();
}

@riverpod
Future<List<Ingredient>> allIngredients(AllIngredientsRef ref) {
  final repo = ref.watch(fridgeRepositoryProvider);
  return repo.getAllIngredients();
}

// ── 재료 페이지네이션 ────────────────────────────────────────────────────────

const _kIngredientPageSize = 30;

/// 재료 목록 페이지네이션 상태.
class IngredientPageState {
  final List<Ingredient> ingredients;
  final bool isLoadingMore;
  final bool hasMore;
  final int nextOffset;
  final String searchQuery;
  final String category;

  const IngredientPageState({
    this.ingredients = const [],
    this.isLoadingMore = false,
    this.hasMore = true,
    this.nextOffset = 0,
    this.searchQuery = '',
    this.category = 'all',
  });

  IngredientPageState copyWith({
    List<Ingredient>? ingredients,
    bool? isLoadingMore,
    bool? hasMore,
    int? nextOffset,
    String? searchQuery,
    String? category,
  }) =>
      IngredientPageState(
        ingredients: ingredients ?? this.ingredients,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        hasMore: hasMore ?? this.hasMore,
        nextOffset: nextOffset ?? this.nextOffset,
        searchQuery: searchQuery ?? this.searchQuery,
        category: category ?? this.category,
      );
}

@riverpod
class IngredientPageNotifier extends _$IngredientPageNotifier {
  static const _pageSize = _kIngredientPageSize;
  int _loadVersion = 0;

  @override
  IngredientPageState build() {
    Future(() => _loadPage(offset: 0, replace: true));
    return const IngredientPageState(isLoadingMore: true);
  }

  Future<void> _loadPage({required int offset, bool replace = false}) async {
    final version = ++_loadVersion;
    state = state.copyWith(isLoadingMore: true);

    final searchQuery = state.searchQuery;
    final category = state.category;

    try {
      final db = ref.read(appDatabaseProvider);
      final rows = await db.ingredientDao.getPageFiltered(
        limit: _pageSize,
        offset: offset,
        searchQuery: searchQuery,
        category: category,
      );

      if (version != _loadVersion) return;

      final mapped = rows
          .map((r) => Ingredient(
                id: r.id,
                name: r.name,
                category: r.category,
                unit: r.unit,
                caloriesPer100g: r.caloriesPer100g,
                carbohydratesPer100g: r.carbohydratesPer100g,
                proteinPer100g: r.proteinPer100g,
                fatPer100g: r.fatPer100g,
                fiberPer100g: r.fiberPer100g,
                sodiumPer100g: r.sodiumPer100g,
                sugarPer100g: r.sugarPer100g,
                saturatedFatPer100g: r.saturatedFatPer100g,
                calciumPer100g: r.calciumPer100g,
                ironPer100g: r.ironPer100g,
                potassiumPer100g: r.potassiumPer100g,
                vitaminCPer100g: r.vitaminCPer100g,
                imageUrl: r.imageUrl,
                createdAt: r.createdAt,
              ))
          .toList();

      final all = replace ? mapped : [...state.ingredients, ...mapped];
      state = state.copyWith(
        ingredients: all,
        isLoadingMore: false,
        hasMore: rows.length >= _pageSize,
        nextOffset: offset + rows.length,
      );
    } catch (e, st) {
      debugPrint('[IngredientPageNotifier] error: $e\n$st');
      if (version == _loadVersion) {
        state = state.copyWith(isLoadingMore: false);
      }
    }
  }

  /// 다음 페이지 로드. 이미 로딩 중이거나 더 이상 없으면 무시.
  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    await _loadPage(offset: state.nextOffset);
  }

  /// 검색어 변경: 처음부터 다시 쿼리.
  Future<void> updateSearchFilter(String searchQuery) async {
    state = state.copyWith(
      searchQuery: searchQuery,
      ingredients: const [],
      nextOffset: 0,
      hasMore: true,
    );
    await _loadPage(offset: 0, replace: true);
  }

  /// 카테고리 변경: 처음부터 다시 쿼리.
  Future<void> updateCategoryFilter(String category) async {
    state = state.copyWith(
      category: category,
      ingredients: const [],
      nextOffset: 0,
      hasMore: true,
    );
    await _loadPage(offset: 0, replace: true);
  }
}

// ── 남은음식·반찬 Providers ──────────────────────────────────────────────────

@riverpod
Stream<List<FridgeLeftover>> fridgeLeftovers(FridgeLeftoversRef ref) {
  final repo = ref.watch(fridgeRepositoryProvider);
  return repo.watchAllLeftovers();
}

@riverpod
Future<FridgeLeftover?> leftoverById(LeftoverByIdRef ref, String id) {
  final repo = ref.watch(fridgeRepositoryProvider);
  return repo.getLeftoverById(id);
}

@riverpod
class FridgeNotifier extends _$FridgeNotifier {
  @override
  void build() {}

  Future<void> addItem(FridgeItem item) async {
    final repo = ref.read(fridgeRepositoryProvider);
    await AddFridgeItem(repo).execute(item);
    ref.invalidate(fridgeItemsProvider);
    ref.invalidate(expiringItemsProvider);
  }

  Future<void> updateItem(FridgeItem item) async {
    final repo = ref.read(fridgeRepositoryProvider);
    await repo.updateItem(item);
    ref.invalidate(fridgeItemsProvider);
    ref.invalidate(expiringItemsProvider);
  }

  Future<void> deleteItem(String id) async {
    final repo = ref.read(fridgeRepositoryProvider);
    await repo.deleteItem(id);
    ref.invalidate(fridgeItemsProvider);
    ref.invalidate(expiringItemsProvider);
  }

  Future<int> deleteExpiredItems() async {
    final repo = ref.read(fridgeRepositoryProvider);
    final count = await repo.deleteExpiredItems();
    ref.invalidate(fridgeItemsProvider);
    ref.invalidate(expiringItemsProvider);
    return count;
  }

  // ── 남은음식·반찬 write operations ─────────────────────────────────────

  Future<void> addLeftover(FridgeLeftover leftover) async {
    final repo = ref.read(fridgeRepositoryProvider);
    await repo.addLeftover(leftover);
    ref.invalidate(fridgeLeftoversProvider);
  }

  Future<void> updateLeftover(FridgeLeftover leftover) async {
    final repo = ref.read(fridgeRepositoryProvider);
    await repo.updateLeftover(leftover);
    ref.invalidate(fridgeLeftoversProvider);
    ref.invalidate(leftoverByIdProvider(leftover.id));
  }

  Future<void> deleteLeftover(String id) async {
    final repo = ref.read(fridgeRepositoryProvider);
    await repo.deleteLeftover(id);
    ref.invalidate(fridgeLeftoversProvider);
  }
}
