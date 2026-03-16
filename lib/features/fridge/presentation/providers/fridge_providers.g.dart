// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'fridge_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fridgeRepositoryHash() => r'7fac6e80374b857d7eb93dc3eadd3bffa914089e';

/// See also [fridgeRepository].
@ProviderFor(fridgeRepository)
final fridgeRepositoryProvider = AutoDisposeProvider<FridgeRepository>.internal(
  fridgeRepository,
  name: r'fridgeRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$fridgeRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FridgeRepositoryRef = AutoDisposeProviderRef<FridgeRepository>;
String _$fridgeItemsHash() => r'b3bab6ca51649cb667f363dfa0c1b82ce2eab50a';

/// See also [fridgeItems].
@ProviderFor(fridgeItems)
final fridgeItemsProvider =
    AutoDisposeStreamProvider<List<FridgeItem>>.internal(
      fridgeItems,
      name: r'fridgeItemsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$fridgeItemsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FridgeItemsRef = AutoDisposeStreamProviderRef<List<FridgeItem>>;
String _$expiringItemsHash() => r'6bd564e8731486b884f308b2bf6dbe09a4a9226c';

/// See also [expiringItems].
@ProviderFor(expiringItems)
final expiringItemsProvider =
    AutoDisposeFutureProvider<List<FridgeItem>>.internal(
      expiringItems,
      name: r'expiringItemsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$expiringItemsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ExpiringItemsRef = AutoDisposeFutureProviderRef<List<FridgeItem>>;
String _$expiredItemsHash() => r'cf3da2b6b6709d91b3d7d4766c3c652b3989636b';

/// See also [expiredItems].
@ProviderFor(expiredItems)
final expiredItemsProvider = AutoDisposeProvider<List<FridgeItem>>.internal(
  expiredItems,
  name: r'expiredItemsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$expiredItemsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ExpiredItemsRef = AutoDisposeProviderRef<List<FridgeItem>>;
String _$allIngredientsHash() => r'2f5627e37168f32d1a692c0186958cdde9885d39';

/// See also [allIngredients].
@ProviderFor(allIngredients)
final allIngredientsProvider =
    AutoDisposeFutureProvider<List<Ingredient>>.internal(
      allIngredients,
      name: r'allIngredientsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allIngredientsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllIngredientsRef = AutoDisposeFutureProviderRef<List<Ingredient>>;
String _$fridgeLeftoversHash() => r'57529b9bd626e1dfde6d4659cca388577f035556';

/// See also [fridgeLeftovers].
@ProviderFor(fridgeLeftovers)
final fridgeLeftoversProvider =
    AutoDisposeStreamProvider<List<FridgeLeftover>>.internal(
      fridgeLeftovers,
      name: r'fridgeLeftoversProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$fridgeLeftoversHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FridgeLeftoversRef = AutoDisposeStreamProviderRef<List<FridgeLeftover>>;
String _$leftoverByIdHash() => r'b1e2d39020a53b1f031859092b73d8a71ce3b653';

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

/// See also [leftoverById].
@ProviderFor(leftoverById)
const leftoverByIdProvider = LeftoverByIdFamily();

/// See also [leftoverById].
class LeftoverByIdFamily extends Family<AsyncValue<FridgeLeftover?>> {
  /// See also [leftoverById].
  const LeftoverByIdFamily();

  /// See also [leftoverById].
  LeftoverByIdProvider call(String id) {
    return LeftoverByIdProvider(id);
  }

  @override
  LeftoverByIdProvider getProviderOverride(
    covariant LeftoverByIdProvider provider,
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
  String? get name => r'leftoverByIdProvider';
}

/// See also [leftoverById].
class LeftoverByIdProvider extends AutoDisposeFutureProvider<FridgeLeftover?> {
  /// See also [leftoverById].
  LeftoverByIdProvider(String id)
    : this._internal(
        (ref) => leftoverById(ref as LeftoverByIdRef, id),
        from: leftoverByIdProvider,
        name: r'leftoverByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$leftoverByIdHash,
        dependencies: LeftoverByIdFamily._dependencies,
        allTransitiveDependencies:
            LeftoverByIdFamily._allTransitiveDependencies,
        id: id,
      );

  LeftoverByIdProvider._internal(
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
    FutureOr<FridgeLeftover?> Function(LeftoverByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: LeftoverByIdProvider._internal(
        (ref) => create(ref as LeftoverByIdRef),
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
  AutoDisposeFutureProviderElement<FridgeLeftover?> createElement() {
    return _LeftoverByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is LeftoverByIdProvider && other.id == id;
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
mixin LeftoverByIdRef on AutoDisposeFutureProviderRef<FridgeLeftover?> {
  /// The parameter `id` of this provider.
  String get id;
}

class _LeftoverByIdProviderElement
    extends AutoDisposeFutureProviderElement<FridgeLeftover?>
    with LeftoverByIdRef {
  _LeftoverByIdProviderElement(super.provider);

  @override
  String get id => (origin as LeftoverByIdProvider).id;
}

String _$ingredientPageNotifierHash() =>
    r'66845ad70a865a2b9ed7148ba231e16400005c34';

/// See also [IngredientPageNotifier].
@ProviderFor(IngredientPageNotifier)
final ingredientPageNotifierProvider =
    AutoDisposeNotifierProvider<
      IngredientPageNotifier,
      IngredientPageState
    >.internal(
      IngredientPageNotifier.new,
      name: r'ingredientPageNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$ingredientPageNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$IngredientPageNotifier = AutoDisposeNotifier<IngredientPageState>;
String _$fridgeNotifierHash() => r'aba831ccb9a45e3df5fafb26d2559218f8b7d4ea';

/// See also [FridgeNotifier].
@ProviderFor(FridgeNotifier)
final fridgeNotifierProvider =
    AutoDisposeNotifierProvider<FridgeNotifier, void>.internal(
      FridgeNotifier.new,
      name: r'fridgeNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$fridgeNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$FridgeNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
