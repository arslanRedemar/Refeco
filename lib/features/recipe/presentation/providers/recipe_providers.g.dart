// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recipe_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$recipeRepositoryHash() => r'8d21f35919f8723308253a79f071d00e46acfa97';

/// See also [recipeRepository].
@ProviderFor(recipeRepository)
final recipeRepositoryProvider = AutoDisposeProvider<RecipeRepository>.internal(
  recipeRepository,
  name: r'recipeRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$recipeRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RecipeRepositoryRef = AutoDisposeProviderRef<RecipeRepository>;
String _$recipesHash() => r'0df9729518efa6b15486f15da6a0b4dce6381cd5';

/// See also [recipes].
@ProviderFor(recipes)
final recipesProvider = AutoDisposeStreamProvider<List<Recipe>>.internal(
  recipes,
  name: r'recipesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$recipesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RecipesRef = AutoDisposeStreamProviderRef<List<Recipe>>;
String _$recipeByIdHash() => r'b0f73b881afb27d7e6020e7c67f265f38aa1bf7b';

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

/// See also [recipeById].
@ProviderFor(recipeById)
const recipeByIdProvider = RecipeByIdFamily();

/// See also [recipeById].
class RecipeByIdFamily extends Family<AsyncValue<Recipe?>> {
  /// See also [recipeById].
  const RecipeByIdFamily();

  /// See also [recipeById].
  RecipeByIdProvider call(String id) {
    return RecipeByIdProvider(id);
  }

  @override
  RecipeByIdProvider getProviderOverride(
    covariant RecipeByIdProvider provider,
  ) {
    return call(provider.id);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recipeByIdProvider';
}

/// See also [recipeById].
class RecipeByIdProvider extends AutoDisposeFutureProvider<Recipe?> {
  /// See also [recipeById].
  RecipeByIdProvider(String id)
    : this._internal(
        (ref) => recipeById(ref as RecipeByIdRef, id),
        from: recipeByIdProvider,
        name: r'recipeByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recipeByIdHash,
        dependencies: RecipeByIdFamily._dependencies,
        allTransitiveDependencies: RecipeByIdFamily._allTransitiveDependencies,
        id: id,
      );

  RecipeByIdProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.id,
  }) : super.internal();

  final String id;

  @override
  Override overrideWith(
    FutureOr<Recipe?> Function(RecipeByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecipeByIdProvider._internal(
        (ref) => create(ref as RecipeByIdRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        id: id,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Recipe?> createElement() {
    return _RecipeByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeByIdProvider && other.id == id;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, id.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecipeByIdRef on AutoDisposeFutureProviderRef<Recipe?> {
  /// The parameter `id` of this provider.
  String get id;
}

class _RecipeByIdProviderElement
    extends AutoDisposeFutureProviderElement<Recipe?>
    with RecipeByIdRef {
  _RecipeByIdProviderElement(super.provider);

  @override
  String get id => (origin as RecipeByIdProvider).id;
}

String _$recipeSearchHash() => r'5578fd8c87e218036ce565ba5511c9f71a741813';

/// 검색어 기반 레시피 조회 (lazy). 검색어가 비어 있으면 빈 목록 반환.
///
/// 레시피 연결 UI처럼 검색어가 있을 때만 DB 쿼리가 필요한 컴포넌트에서 사용.
/// 전체 스트림([recipesProvider]) 대신 최대 10건만 로드해 오버헤드를 최소화한다.
///
/// Copied from [recipeSearch].
@ProviderFor(recipeSearch)
const recipeSearchProvider = RecipeSearchFamily();

/// 검색어 기반 레시피 조회 (lazy). 검색어가 비어 있으면 빈 목록 반환.
///
/// 레시피 연결 UI처럼 검색어가 있을 때만 DB 쿼리가 필요한 컴포넌트에서 사용.
/// 전체 스트림([recipesProvider]) 대신 최대 10건만 로드해 오버헤드를 최소화한다.
///
/// Copied from [recipeSearch].
class RecipeSearchFamily extends Family<AsyncValue<List<Recipe>>> {
  /// 검색어 기반 레시피 조회 (lazy). 검색어가 비어 있으면 빈 목록 반환.
  ///
  /// 레시피 연결 UI처럼 검색어가 있을 때만 DB 쿼리가 필요한 컴포넌트에서 사용.
  /// 전체 스트림([recipesProvider]) 대신 최대 10건만 로드해 오버헤드를 최소화한다.
  ///
  /// Copied from [recipeSearch].
  const RecipeSearchFamily();

  /// 검색어 기반 레시피 조회 (lazy). 검색어가 비어 있으면 빈 목록 반환.
  ///
  /// 레시피 연결 UI처럼 검색어가 있을 때만 DB 쿼리가 필요한 컴포넌트에서 사용.
  /// 전체 스트림([recipesProvider]) 대신 최대 10건만 로드해 오버헤드를 최소화한다.
  ///
  /// Copied from [recipeSearch].
  RecipeSearchProvider call(String query) {
    return RecipeSearchProvider(query);
  }

  @override
  RecipeSearchProvider getProviderOverride(
    covariant RecipeSearchProvider provider,
  ) {
    return call(provider.query);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recipeSearchProvider';
}

/// 검색어 기반 레시피 조회 (lazy). 검색어가 비어 있으면 빈 목록 반환.
///
/// 레시피 연결 UI처럼 검색어가 있을 때만 DB 쿼리가 필요한 컴포넌트에서 사용.
/// 전체 스트림([recipesProvider]) 대신 최대 10건만 로드해 오버헤드를 최소화한다.
///
/// Copied from [recipeSearch].
class RecipeSearchProvider extends AutoDisposeFutureProvider<List<Recipe>> {
  /// 검색어 기반 레시피 조회 (lazy). 검색어가 비어 있으면 빈 목록 반환.
  ///
  /// 레시피 연결 UI처럼 검색어가 있을 때만 DB 쿼리가 필요한 컴포넌트에서 사용.
  /// 전체 스트림([recipesProvider]) 대신 최대 10건만 로드해 오버헤드를 최소화한다.
  ///
  /// Copied from [recipeSearch].
  RecipeSearchProvider(String query)
    : this._internal(
        (ref) => recipeSearch(ref as RecipeSearchRef, query),
        from: recipeSearchProvider,
        name: r'recipeSearchProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recipeSearchHash,
        dependencies: RecipeSearchFamily._dependencies,
        allTransitiveDependencies:
            RecipeSearchFamily._allTransitiveDependencies,
        query: query,
      );

  RecipeSearchProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.query,
  }) : super.internal();

  final String query;

  @override
  Override overrideWith(
    FutureOr<List<Recipe>> Function(RecipeSearchRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecipeSearchProvider._internal(
        (ref) => create(ref as RecipeSearchRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        query: query,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<Recipe>> createElement() {
    return _RecipeSearchProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecipeSearchProvider && other.query == query;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, query.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecipeSearchRef on AutoDisposeFutureProviderRef<List<Recipe>> {
  /// The parameter `query` of this provider.
  String get query;
}

class _RecipeSearchProviderElement
    extends AutoDisposeFutureProviderElement<List<Recipe>>
    with RecipeSearchRef {
  _RecipeSearchProviderElement(super.provider);

  @override
  String get query => (origin as RecipeSearchProvider).query;
}

String _$recommendedRecipesHash() =>
    r'40902968604dfb346fbbb83ba16a55da7e4dbeaf';

/// See also [recommendedRecipes].
@ProviderFor(recommendedRecipes)
const recommendedRecipesProvider = RecommendedRecipesFamily();

/// See also [recommendedRecipes].
class RecommendedRecipesFamily extends Family<AsyncValue<List<RecipeScore>>> {
  /// See also [recommendedRecipes].
  const RecommendedRecipesFamily();

  /// See also [recommendedRecipes].
  RecommendedRecipesProvider call({String? mealType}) {
    return RecommendedRecipesProvider(mealType: mealType);
  }

  @override
  RecommendedRecipesProvider getProviderOverride(
    covariant RecommendedRecipesProvider provider,
  ) {
    return call(mealType: provider.mealType);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'recommendedRecipesProvider';
}

/// See also [recommendedRecipes].
class RecommendedRecipesProvider
    extends AutoDisposeFutureProvider<List<RecipeScore>> {
  /// See also [recommendedRecipes].
  RecommendedRecipesProvider({String? mealType})
    : this._internal(
        (ref) => recommendedRecipes(
          ref as RecommendedRecipesRef,
          mealType: mealType,
        ),
        from: recommendedRecipesProvider,
        name: r'recommendedRecipesProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$recommendedRecipesHash,
        dependencies: RecommendedRecipesFamily._dependencies,
        allTransitiveDependencies:
            RecommendedRecipesFamily._allTransitiveDependencies,
        mealType: mealType,
      );

  RecommendedRecipesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.mealType,
  }) : super.internal();

  final String? mealType;

  @override
  Override overrideWith(
    FutureOr<List<RecipeScore>> Function(RecommendedRecipesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: RecommendedRecipesProvider._internal(
        (ref) => create(ref as RecommendedRecipesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        mealType: mealType,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<RecipeScore>> createElement() {
    return _RecommendedRecipesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is RecommendedRecipesProvider && other.mealType == mealType;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, mealType.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin RecommendedRecipesRef on AutoDisposeFutureProviderRef<List<RecipeScore>> {
  /// The parameter `mealType` of this provider.
  String? get mealType;
}

class _RecommendedRecipesProviderElement
    extends AutoDisposeFutureProviderElement<List<RecipeScore>>
    with RecommendedRecipesRef {
  _RecommendedRecipesProviderElement(super.provider);

  @override
  String? get mealType => (origin as RecommendedRecipesProvider).mealType;
}

String _$recipePageNotifierHash() =>
    r'73b94d032afb9391d8cb5031e90647ee81a55819';

/// See also [RecipePageNotifier].
@ProviderFor(RecipePageNotifier)
final recipePageNotifierProvider =
    AutoDisposeNotifierProvider<RecipePageNotifier, RecipePageState>.internal(
      RecipePageNotifier.new,
      name: r'recipePageNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$recipePageNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$RecipePageNotifier = AutoDisposeNotifier<RecipePageState>;
String _$recipeNotifierHash() => r'b06fd0e67ac23a9f4aae4e6dc5361cc7557007de';

/// See also [RecipeNotifier].
@ProviderFor(RecipeNotifier)
final recipeNotifierProvider =
    AutoDisposeNotifierProvider<RecipeNotifier, void>.internal(
      RecipeNotifier.new,
      name: r'recipeNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$recipeNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$RecipeNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
