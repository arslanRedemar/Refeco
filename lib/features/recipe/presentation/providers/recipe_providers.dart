import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../fridge/presentation/providers/fridge_providers.dart';
import '../../../health_profile/presentation/providers/health_profile_providers.dart';
import '../../../shopping_list/presentation/providers/shopping_list_providers.dart';
import '../../data/repositories/recipe_repository_impl.dart';
import '../../domain/entities/recipe.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../../domain/usecases/recommend_recipes.dart';

part 'recipe_providers.g.dart';

// ── 페이지네이션 상수 ─────────────────────────────────────────
const _kPageSize = 20;

// ── 레시피 페이지 상태 ────────────────────────────────────────

/// 레시피 목록 페이지네이션 상태.
///
/// - [recipes]: 지금까지 로드된 전체 레시피(DB 필터 적용, 태그 필터 미적용)
/// - [isLoadingMore]: 현재 페이지를 불러오는 중인지 여부
/// - [hasMore]: 다음 페이지가 존재할 가능성이 있는지 여부
/// - [nextOffset]: 다음 페이지 쿼리에 사용할 DB offset
/// - [searchQuery], [category], [mealType]: DB 단계에서 적용되는 필터
/// - [tags]: 메모리에서 적용되는 추가 필터 (다중 선택)
/// - [sortBy]: 메모리에서 적용되는 정렬 기준
class RecipePageState {
  final List<Recipe> recipes;
  final bool isLoadingMore;
  final bool hasMore;
  final int nextOffset;
  final String searchQuery;
  final String category;
  final String mealType;
  final List<String> tags;
  final String sortBy;

  const RecipePageState({
    this.recipes = const [],
    this.isLoadingMore = false,
    this.hasMore = true,
    this.nextOffset = 0,
    this.searchQuery = '',
    this.category = 'all',
    this.mealType = 'all',
    this.tags = const [],
    this.sortBy = 'default',
  });

  RecipePageState copyWith({
    List<Recipe>? recipes,
    bool? isLoadingMore,
    bool? hasMore,
    int? nextOffset,
    String? searchQuery,
    String? category,
    String? mealType,
    List<String>? tags,
    String? sortBy,
  }) =>
      RecipePageState(
        recipes: recipes ?? this.recipes,
        isLoadingMore: isLoadingMore ?? this.isLoadingMore,
        hasMore: hasMore ?? this.hasMore,
        nextOffset: nextOffset ?? this.nextOffset,
        searchQuery: searchQuery ?? this.searchQuery,
        category: category ?? this.category,
        mealType: mealType ?? this.mealType,
        tags: tags ?? this.tags,
        sortBy: sortBy ?? this.sortBy,
      );

  /// 태그 필터와 정렬을 메모리에서 적용한 최종 표시용 목록.
  List<Recipe> get displayRecipes {
    var result = tags.isEmpty
        ? List<Recipe>.from(recipes)
        : recipes.where((r) => tags.every((t) => r.tags.contains(t))).toList();

    switch (sortBy) {
      case 'time':
        result.sort(
            (a, b) => a.cookingTimeMinutes.compareTo(b.cookingTimeMinutes));
      case 'calories':
        result.sort((a, b) {
          final ca = a.nutritionInfo?.calories ?? double.infinity;
          final cb = b.nutritionInfo?.calories ?? double.infinity;
          return ca.compareTo(cb);
        });
    }
    return result;
  }
}

@riverpod
RecipeRepository recipeRepository(RecipeRepositoryRef ref) {
  final db = ref.watch(appDatabaseProvider);
  return RecipeRepositoryImpl(db.recipeDao);
}

@riverpod
Stream<List<Recipe>> recipes(RecipesRef ref) {
  final repo = ref.watch(recipeRepositoryProvider);
  return repo.watchAll();
}

@riverpod
Future<Recipe?> recipeById(RecipeByIdRef ref, String id) {
  final repo = ref.watch(recipeRepositoryProvider);
  return repo.getById(id);
}

/// 검색어 기반 레시피 조회 (lazy). 검색어가 비어 있으면 빈 목록 반환.
///
/// 레시피 연결 UI처럼 검색어가 있을 때만 DB 쿼리가 필요한 컴포넌트에서 사용.
/// 전체 스트림([recipesProvider]) 대신 최대 10건만 로드해 오버헤드를 최소화한다.
@riverpod
Future<List<Recipe>> recipeSearch(RecipeSearchRef ref, String query) async {
  if (query.trim().isEmpty) return const [];
  final repo = ref.watch(recipeRepositoryProvider);
  return repo.getPage(
    pageSize: 10,
    offset: 0,
    searchQuery: query.trim(),
  );
}

@riverpod
Future<List<RecipeScore>> recommendedRecipes(
  RecommendedRecipesRef ref, {
  String? mealType,
}) async {
  final allRecipesAsync = ref.watch(recipesProvider);
  final fridgeItemsAsync = ref.watch(fridgeItemsProvider);
  final profileAsync = ref.watch(activeHealthProfileProvider);
  // Watch fridge-only mode so the provider re-computes when the setting changes.
  final fridgeOnlyAsync = ref.watch(fridgeOnlyModeProvider);

  final allRecipes = allRecipesAsync.valueOrNull ?? [];
  final fridgeItems = fridgeItemsAsync.valueOrNull ?? [];
  final profileWithRestrictions = profileAsync.valueOrNull;
  final fridgeOnly = fridgeOnlyAsync.valueOrNull ?? false;

  return RecommendRecipes().execute(
    allRecipes: allRecipes,
    fridgeItems: fridgeItems,
    healthProfile: profileWithRestrictions?.profile,
    healthRestrictions: profileWithRestrictions?.restrictions ?? [],
    mealType: mealType,
    limit: 20,
    fridgeOnly: fridgeOnly,
  );
}

// ── 페이지네이션 Notifier ─────────────────────────────────────

@riverpod
class RecipePageNotifier extends _$RecipePageNotifier {
  static const _pageSize = _kPageSize;

  /// 진행 중인 로드 요청의 버전 번호.
  /// 필터 변경 시 이전 요청 결과를 무시하는 데 사용한다.
  int _loadVersion = 0;

  @override
  RecipePageState build() {
    // build()가 반환된 뒤 첫 페이지를 비동기로 로드한다.
    Future(() => _loadPage(offset: 0, replace: true));
    return const RecipePageState(isLoadingMore: true);
  }

  Future<void> _loadPage({required int offset, bool replace = false}) async {
    final version = ++_loadVersion;
    state = state.copyWith(isLoadingMore: true);

    // await 전에 현재 필터 값을 캡처 (비동기 실행 중 상태 변경에 대비)
    final searchQuery = state.searchQuery;
    final category = state.category;
    final mealType = state.mealType;

    try {
      final repo = ref.read(recipeRepositoryProvider);
      final newRecipes = await repo.getPage(
        pageSize: _pageSize,
        offset: offset,
        searchQuery: searchQuery,
        category: category,
        mealType: mealType,
      );

      // 더 최신 요청이 시작됐으면 이 결과를 버린다.
      if (version != _loadVersion) return;

      final allRecipes =
          replace ? newRecipes : [...state.recipes, ...newRecipes];

      state = state.copyWith(
        recipes: allRecipes,
        isLoadingMore: false,
        hasMore: newRecipes.length >= _pageSize,
        nextOffset: offset + newRecipes.length,
      );
    } catch (e, st) {
      debugPrint('[RecipePageNotifier] _loadPage error: $e\n$st');
      if (version == _loadVersion) {
        state = state.copyWith(isLoadingMore: false);
      }
    }
  }

  /// 다음 페이지를 로드한다. 이미 로딩 중이거나 더 이상 없으면 무시.
  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    await _loadPage(offset: state.nextOffset);
  }

  /// 검색어 변경: DB를 다시 처음부터 쿼리한다.
  Future<void> updateSearchFilter(String searchQuery) async {
    state = state.copyWith(
      searchQuery: searchQuery,
      recipes: const [],
      nextOffset: 0,
      hasMore: true,
    );
    await _loadPage(offset: 0, replace: true);
  }

  /// 카테고리 필터 변경: DB를 다시 처음부터 쿼리한다.
  Future<void> updateCategoryFilter(String category) async {
    state = state.copyWith(
      category: category,
      recipes: const [],
      nextOffset: 0,
      hasMore: true,
    );
    await _loadPage(offset: 0, replace: true);
  }

  /// 식사 유형 필터 변경: DB를 다시 처음부터 쿼리한다.
  Future<void> updateMealTypeFilter(String mealType) async {
    state = state.copyWith(
      mealType: mealType,
      recipes: const [],
      nextOffset: 0,
      hasMore: true,
    );
    await _loadPage(offset: 0, replace: true);
  }

  /// 태그 필터 변경: 메모리 필터이므로 DB 재쿼리 없이 상태만 변경.
  void updateTagsFilter(List<String> tags) {
    state = state.copyWith(tags: tags);
  }

  /// 정렬 기준 변경: 메모리 정렬이므로 DB 재쿼리 없이 상태만 변경.
  void updateSortBy(String sortBy) {
    state = state.copyWith(sortBy: sortBy);
  }

  /// 현재 필터를 유지한 채 첫 페이지부터 새로고침한다.
  Future<void> refresh() async {
    state = state.copyWith(
      recipes: const [],
      nextOffset: 0,
      hasMore: true,
    );
    await _loadPage(offset: 0, replace: true);
  }
}

// ── CRUD Notifier ─────────────────────────────────────────────

@riverpod
class RecipeNotifier extends _$RecipeNotifier {
  @override
  void build() {}

  Future<void> addRecipe(Recipe recipe) async {
    final repo = ref.read(recipeRepositoryProvider);
    await repo.addRecipe(recipe);
    ref.invalidate(recipesProvider);
    ref.read(recipePageNotifierProvider.notifier).refresh();
  }

  Future<void> updateRecipe(Recipe recipe) async {
    final repo = ref.read(recipeRepositoryProvider);
    await repo.updateRecipe(recipe);
    ref.invalidate(recipesProvider);
    ref.invalidate(recipeByIdProvider(recipe.id));
    ref.read(recipePageNotifierProvider.notifier).refresh();
  }

  Future<void> deleteRecipe(String id) async {
    final repo = ref.read(recipeRepositoryProvider);
    await repo.deleteRecipe(id);
    ref.invalidate(recipesProvider);
    ref.read(recipePageNotifierProvider.notifier).refresh();
  }
}
