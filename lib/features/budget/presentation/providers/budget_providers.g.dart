// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'budget_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$ingredientGramsPerUnitMapHash() =>
    r'a3cf6d7fa333b50391b7f2aaddd1f2441d5828fe';

/// `assets/data/ingredients.json`에서 재료별 단위-그램 환산 맵을 로드합니다.
///
/// 반환 형태: { 재료명 → { 단위 → 그램수 } }
/// 예) { '밥' → { '공기': 200.0, 'g': 1.0 }, '당근' → { '개': 150.0, 'g': 1.0 }, ... }
///
/// Copied from [ingredientGramsPerUnitMap].
@ProviderFor(ingredientGramsPerUnitMap)
final ingredientGramsPerUnitMapProvider =
    AutoDisposeFutureProvider<Map<String, Map<String, double>>>.internal(
      ingredientGramsPerUnitMap,
      name: r'ingredientGramsPerUnitMapProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$ingredientGramsPerUnitMapHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IngredientGramsPerUnitMapRef =
    AutoDisposeFutureProviderRef<Map<String, Map<String, double>>>;
String _$ingredientPricesJsonHash() =>
    r'ed774292ffd0aedbc03ebbf625d6e1ab6ec934fb';

/// Loads `assets/data/ingredient_prices.json` and returns a lookup map.
///
/// Keys are the exact ingredient names from `assets/data/ingredients.json`.
/// Values are (pricePerUnit, unit, unitSize) tuples.
///
/// Copied from [ingredientPricesJson].
@ProviderFor(ingredientPricesJson)
final ingredientPricesJsonProvider =
    AutoDisposeFutureProvider<Map<String, (double, String, double)>>.internal(
      ingredientPricesJson,
      name: r'ingredientPricesJsonProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$ingredientPricesJsonHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IngredientPricesJsonRef =
    AutoDisposeFutureProviderRef<Map<String, (double, String, double)>>;
String _$priceRepositoryHash() => r'39b69af79cb33220991cc88b6f1f877e58571ae3';

/// Provides the active [PriceRepository] implementation.
///
/// Reads price defaults from `assets/data/ingredient_prices.json` (keyed by
/// the exact ingredient names from `ingredients.json`) and merges user-defined
/// overrides from the local Drift database on top.
///
/// To swap to a remote implementation in the future, change only this provider.
///
/// Copied from [priceRepository].
@ProviderFor(priceRepository)
final priceRepositoryProvider =
    AutoDisposeFutureProvider<PriceRepository>.internal(
      priceRepository,
      name: r'priceRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$priceRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PriceRepositoryRef = AutoDisposeFutureProviderRef<PriceRepository>;
String _$ingredientPricesHash() => r'c99d39053ef6251305a0c653be1820cf6b102352';

/// Returns the merged list of all ingredient prices (JSON defaults + DB overrides).
///
/// Copied from [ingredientPrices].
@ProviderFor(ingredientPrices)
final ingredientPricesProvider =
    AutoDisposeFutureProvider<List<IngredientPrice>>.internal(
      ingredientPrices,
      name: r'ingredientPricesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$ingredientPricesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IngredientPricesRef =
    AutoDisposeFutureProviderRef<List<IngredientPrice>>;
String _$recipeCostHash() => r'564abb9654c3375263ae3cfcc9b36fda10ae99b6';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// Calculates the total ingredient cost for the recipe identified by [recipeId].
///
/// Calculation formula per ingredient:
///   cost = requiredQuantity / unitSize * pricePerUnit
///
/// When no price data matches an ingredient, [_kFallbackPricePer100] per 100 g
/// is used and [IngredientCostItem.isEstimated] is set to true.
///
/// Copied from [recipeCost].
@ProviderFor(recipeCost)
const recipeCostProvider = RecipeCostFamily();

/// Calculates the total ingredient cost for the recipe identified by [recipeId].
///
/// Calculation formula per ingredient:
///   cost = requiredQuantity / unitSize * pricePerUnit
///
/// When no price data matches an ingredient, [_kFallbackPricePer100] per 100 g
/// is used and [IngredientCostItem.isEstimated] is set to true.
///
/// Copied from [recipeCost].
class RecipeCostFamily extends Family<AsyncValue<RecipeCost>> {
  /// Calculates the total ingredient cost for the recipe identified by [recipeId].
  ///
  /// Calculation formula per ingredient:
  ///   cost = requiredQuantity / unitSize * pricePerUnit
  ///
  /// When no price data matches an ingredient, [_kFallbackPricePer100] per 100 g
  /// is used and [IngredientCostItem.isEstimated] is set to true.
  ///
  /// Copied from [recipeCost].
  const RecipeCostFamily();

  /// Calculates the total ingredient cost for the recipe identified by [recipeId].
  ///
  /// Calculation formula per ingredient:
  ///   cost = requiredQuantity / unitSize * pricePerUnit
  ///
  /// When no price data matches an ingredient, [_kFallbackPricePer100] per 100 g
  /// is used and [IngredientCostItem.isEstimated] is set to true.
  ///
  /// Copied from [recipeCost].
  RecipeCostProvider call(String recipeId) {
    return RecipeCostProvider(recipeId);
  }

  @override
  RecipeCostProvider getProviderOverride(
    covariant RecipeCostProvider provider,
  ) {
    return call(provider.recipeId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recipeCostProvider';
}

/// Calculates the total ingredient cost for the recipe identified by [recipeId].
///
/// Calculation formula per ingredient:
///   cost = requiredQuantity / unitSize * pricePerUnit
///
/// When no price data matches an ingredient, [_kFallbackPricePer100] per 100 g
/// is used and [IngredientCostItem.isEstimated] is set to true.
///
/// Copied from [recipeCost].
class RecipeCostProvider extends AutoDisposeFutureProvider<RecipeCost> {
  /// Calculates the total ingredient cost for the recipe identified by [recipeId].
  ///
  /// Calculation formula per ingredient:
  ///   cost = requiredQuantity / unitSize * pricePerUnit
  ///
  /// When no price data matches an ingredient, [_kFallbackPricePer100] per 100 g
  /// is used and [IngredientCostItem.isEstimated] is set to true.
  ///
  /// Copied from [recipeCost].
  RecipeCostProvider(String recipeId)
    : this._internal(
        (ref) => recipeCost(ref as RecipeCostRef, recipeId),
        from: recipeCostProvider,
        name: r'recipeCostProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recipeCostHash,
        dependencies: RecipeCostFamily._dependencies,
        allTransitiveDependencies: RecipeCostFamily._allTransitiveDependencies,
        recipeId: recipeId,
      );

  RecipeCostProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.recipeId,
  }) : super.internal();

  final String recipeId;

  @override
  Override overrideWith(
    FutureOr<RecipeCost> Function(RecipeCostRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecipeCostProvider._internal(
        (ref) => create(ref as RecipeCostRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        recipeId: recipeId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<RecipeCost> createElement() {
    return _RecipeCostProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeCostProvider && other.recipeId == recipeId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, recipeId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecipeCostRef on AutoDisposeFutureProviderRef<RecipeCost> {
  /// The parameter `recipeId` of this provider.
  String get recipeId;
}

class _RecipeCostProviderElement
    extends AutoDisposeFutureProviderElement<RecipeCost>
    with RecipeCostRef {
  _RecipeCostProviderElement(super.provider);

  @override
  String get recipeId => (origin as RecipeCostProvider).recipeId;
}

String _$allRecipesCostMapHash() => r'5d86e70c22064061a0865d5ddb8e11aab0e0c0d1';

/// 모든 레시피에 대한 예상 비용 맵(recipeId → 원)을 반환합니다.
///
/// 식단 생성 시 가격 절약 모드에서 레시피 정렬에 활용됩니다.
///
/// Copied from [allRecipesCostMap].
@ProviderFor(allRecipesCostMap)
final allRecipesCostMapProvider =
    AutoDisposeFutureProvider<Map<String, double>>.internal(
      allRecipesCostMap,
      name: r'allRecipesCostMapProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allRecipesCostMapHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllRecipesCostMapRef =
    AutoDisposeFutureProviderRef<Map<String, double>>;
String _$dailyMealCostsHash() => r'10ef3508acd9ee3f105d2ccf43e9b45d80a2543d';

/// Returns a map of ISO date strings to [DailyMealCost] lists for [planId].
///
/// The map key format is 'yyyy-MM-dd' to avoid Freezed serialisation issues
/// with [DateTime] keys. Each date maps to a list of costs grouped by meal type.
///
/// Copied from [dailyMealCosts].
@ProviderFor(dailyMealCosts)
const dailyMealCostsProvider = DailyMealCostsFamily();

/// Returns a map of ISO date strings to [DailyMealCost] lists for [planId].
///
/// The map key format is 'yyyy-MM-dd' to avoid Freezed serialisation issues
/// with [DateTime] keys. Each date maps to a list of costs grouped by meal type.
///
/// Copied from [dailyMealCosts].
class DailyMealCostsFamily
    extends Family<AsyncValue<Map<String, List<DailyMealCost>>>> {
  /// Returns a map of ISO date strings to [DailyMealCost] lists for [planId].
  ///
  /// The map key format is 'yyyy-MM-dd' to avoid Freezed serialisation issues
  /// with [DateTime] keys. Each date maps to a list of costs grouped by meal type.
  ///
  /// Copied from [dailyMealCosts].
  const DailyMealCostsFamily();

  /// Returns a map of ISO date strings to [DailyMealCost] lists for [planId].
  ///
  /// The map key format is 'yyyy-MM-dd' to avoid Freezed serialisation issues
  /// with [DateTime] keys. Each date maps to a list of costs grouped by meal type.
  ///
  /// Copied from [dailyMealCosts].
  DailyMealCostsProvider call(String planId) {
    return DailyMealCostsProvider(planId);
  }

  @override
  DailyMealCostsProvider getProviderOverride(
    covariant DailyMealCostsProvider provider,
  ) {
    return call(provider.planId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'dailyMealCostsProvider';
}

/// Returns a map of ISO date strings to [DailyMealCost] lists for [planId].
///
/// The map key format is 'yyyy-MM-dd' to avoid Freezed serialisation issues
/// with [DateTime] keys. Each date maps to a list of costs grouped by meal type.
///
/// Copied from [dailyMealCosts].
class DailyMealCostsProvider
    extends AutoDisposeFutureProvider<Map<String, List<DailyMealCost>>> {
  /// Returns a map of ISO date strings to [DailyMealCost] lists for [planId].
  ///
  /// The map key format is 'yyyy-MM-dd' to avoid Freezed serialisation issues
  /// with [DateTime] keys. Each date maps to a list of costs grouped by meal type.
  ///
  /// Copied from [dailyMealCosts].
  DailyMealCostsProvider(String planId)
    : this._internal(
        (ref) => dailyMealCosts(ref as DailyMealCostsRef, planId),
        from: dailyMealCostsProvider,
        name: r'dailyMealCostsProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$dailyMealCostsHash,
        dependencies: DailyMealCostsFamily._dependencies,
        allTransitiveDependencies:
            DailyMealCostsFamily._allTransitiveDependencies,
        planId: planId,
      );

  DailyMealCostsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.planId,
  }) : super.internal();

  final String planId;

  @override
  Override overrideWith(
    FutureOr<Map<String, List<DailyMealCost>>> Function(
      DailyMealCostsRef provider,
    )
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: DailyMealCostsProvider._internal(
        (ref) => create(ref as DailyMealCostsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        planId: planId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<String, List<DailyMealCost>>>
  createElement() {
    return _DailyMealCostsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is DailyMealCostsProvider && other.planId == planId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, planId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin DailyMealCostsRef
    on AutoDisposeFutureProviderRef<Map<String, List<DailyMealCost>>> {
  /// The parameter `planId` of this provider.
  String get planId;
}

class _DailyMealCostsProviderElement
    extends AutoDisposeFutureProviderElement<Map<String, List<DailyMealCost>>>
    with DailyMealCostsRef {
  _DailyMealCostsProviderElement(super.provider);

  @override
  String get planId => (origin as DailyMealCostsProvider).planId;
}

String _$dailyBudgetLimitHash() => r'c225e37845b70a84f170763d13f5812f8dd88d03';

/// Reads the daily budget limit from [SharedPreferences].
///
/// Returns 0.0 when no limit has been set (meaning unlimited).
///
/// Copied from [dailyBudgetLimit].
@ProviderFor(dailyBudgetLimit)
final dailyBudgetLimitProvider = AutoDisposeFutureProvider<double>.internal(
  dailyBudgetLimit,
  name: r'dailyBudgetLimitProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$dailyBudgetLimitHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DailyBudgetLimitRef = AutoDisposeFutureProviderRef<double>;
String _$budgetNotifierHash() => r'dfbc9a9f3841ea3b0cb4fba8c86ffec73b5f0674';

/// Handles budget-related write operations.
///
/// Mutations update [SharedPreferences] or the price repository and then
/// invalidate the relevant providers so the UI rebuilds automatically.
///
/// Copied from [BudgetNotifier].
@ProviderFor(BudgetNotifier)
final budgetNotifierProvider =
    AutoDisposeNotifierProvider<BudgetNotifier, AsyncValue<void>>.internal(
      BudgetNotifier.new,
      name: r'budgetNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$budgetNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$BudgetNotifier = AutoDisposeNotifier<AsyncValue<void>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
