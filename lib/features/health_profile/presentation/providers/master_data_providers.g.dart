// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'master_data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$diseasesHash() => r'243ae4d6f2cc65f7133a968555d0ce649da12e46';

/// See also [diseases].
@ProviderFor(diseases)
final diseasesProvider =
    AutoDisposeStreamProvider<List<DiseasesTableData>>.internal(
      diseases,
      name: r'diseasesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$diseasesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DiseasesRef = AutoDisposeStreamProviderRef<List<DiseasesTableData>>;
String _$allergensHash() => r'addd30c16c49d148244add5e2e0ac861d49558ea';

/// See also [allergens].
@ProviderFor(allergens)
final allergensProvider =
    AutoDisposeStreamProvider<List<AllergensTableData>>.internal(
      allergens,
      name: r'allergensProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$allergensHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef AllergensRef = AutoDisposeStreamProviderRef<List<AllergensTableData>>;
String _$dietaryPreferencesHash() =>
    r'e1b47686c624daafd178e49bc8ccec72c87fb0a0';

/// See also [dietaryPreferences].
@ProviderFor(dietaryPreferences)
final dietaryPreferencesProvider =
    AutoDisposeStreamProvider<List<DietaryPreferencesTableData>>.internal(
      dietaryPreferences,
      name: r'dietaryPreferencesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$dietaryPreferencesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DietaryPreferencesRef =
    AutoDisposeStreamProviderRef<List<DietaryPreferencesTableData>>;
String _$referenceDataHash() => r'827ee5116717c43f98247d56db222aaff59d408f';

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

/// See also [referenceData].
@ProviderFor(referenceData)
const referenceDataProvider = ReferenceDataFamily();

/// See also [referenceData].
class ReferenceDataFamily
    extends Family<AsyncValue<List<ReferenceDataTableData>>> {
  /// See also [referenceData].
  const ReferenceDataFamily();

  /// See also [referenceData].
  ReferenceDataProvider call(String type) {
    return ReferenceDataProvider(type);
  }

  @override
  ReferenceDataProvider getProviderOverride(
    covariant ReferenceDataProvider provider,
  ) {
    return call(provider.type);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'referenceDataProvider';
}

/// See also [referenceData].
class ReferenceDataProvider
    extends AutoDisposeFutureProvider<List<ReferenceDataTableData>> {
  /// See also [referenceData].
  ReferenceDataProvider(String type)
    : this._internal(
        (ref) => referenceData(ref as ReferenceDataRef, type),
        from: referenceDataProvider,
        name: r'referenceDataProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$referenceDataHash,
        dependencies: ReferenceDataFamily._dependencies,
        allTransitiveDependencies:
            ReferenceDataFamily._allTransitiveDependencies,
        type: type,
      );

  ReferenceDataProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.type,
  }) : super.internal();

  final String type;

  @override
  Override overrideWith(
    FutureOr<List<ReferenceDataTableData>> Function(ReferenceDataRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ReferenceDataProvider._internal(
        (ref) => create(ref as ReferenceDataRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        type: type,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<ReferenceDataTableData>>
  createElement() {
    return _ReferenceDataProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ReferenceDataProvider && other.type == type;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, type.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ReferenceDataRef
    on AutoDisposeFutureProviderRef<List<ReferenceDataTableData>> {
  /// The parameter `type` of this provider.
  String get type;
}

class _ReferenceDataProviderElement
    extends AutoDisposeFutureProviderElement<List<ReferenceDataTableData>>
    with ReferenceDataRef {
  _ReferenceDataProviderElement(super.provider);

  @override
  String get type => (origin as ReferenceDataProvider).type;
}

String _$recipeCategoriesHash() => r'535417a872304c8f8291c08c9b750d7731f47d57';

/// See also [recipeCategories].
@ProviderFor(recipeCategories)
final recipeCategoriesProvider =
    AutoDisposeFutureProvider<List<String>>.internal(
      recipeCategories,
      name: r'recipeCategoriesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$recipeCategoriesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef RecipeCategoriesRef = AutoDisposeFutureProviderRef<List<String>>;
String _$ingredientCategoriesHash() =>
    r'd2f111b5531e424f65d14dd1e7a681eeeef8d4b9';

/// See also [ingredientCategories].
@ProviderFor(ingredientCategories)
final ingredientCategoriesProvider =
    AutoDisposeFutureProvider<List<String>>.internal(
      ingredientCategories,
      name: r'ingredientCategoriesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$ingredientCategoriesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef IngredientCategoriesRef = AutoDisposeFutureProviderRef<List<String>>;
String _$mealTypesHash() => r'7f4bc5bafaf992c86fdbe6f05dee26cee7a3566c';

/// See also [mealTypes].
@ProviderFor(mealTypes)
final mealTypesProvider =
    AutoDisposeFutureProvider<List<ReferenceDataTableData>>.internal(
      mealTypes,
      name: r'mealTypesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$mealTypesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MealTypesRef =
    AutoDisposeFutureProviderRef<List<ReferenceDataTableData>>;
String _$storageLocationsHash() => r'22d9f9241a59c20fb6a1148cdd99fd46d4e24847';

/// See also [storageLocations].
@ProviderFor(storageLocations)
final storageLocationsProvider =
    AutoDisposeFutureProvider<List<ReferenceDataTableData>>.internal(
      storageLocations,
      name: r'storageLocationsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$storageLocationsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef StorageLocationsRef =
    AutoDisposeFutureProviderRef<List<ReferenceDataTableData>>;
String _$unitsHash() => r'e22fdbc42a4f364f97654f1aa5b2bf7dbe869846';

/// See also [units].
@ProviderFor(units)
final unitsProvider = AutoDisposeFutureProvider<List<String>>.internal(
  units,
  name: r'unitsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$unitsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UnitsRef = AutoDisposeFutureProviderRef<List<String>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
