// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_plan_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mealPlanRepositoryHash() =>
    r'5252886be008c9d50987d1586bd691439a973034';

/// See also [mealPlanRepository].
@ProviderFor(mealPlanRepository)
final mealPlanRepositoryProvider =
    AutoDisposeProvider<MealPlanRepositoryImpl>.internal(
      mealPlanRepository,
      name: r'mealPlanRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$mealPlanRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MealPlanRepositoryRef = AutoDisposeProviderRef<MealPlanRepositoryImpl>;
String _$mealPlansHash() => r'ba73f927b53b4c8baf93699858b91f815adf4e73';

/// See also [mealPlans].
@ProviderFor(mealPlans)
final mealPlansProvider = AutoDisposeStreamProvider<List<MealPlan>>.internal(
  mealPlans,
  name: r'mealPlansProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$mealPlansHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MealPlansRef = AutoDisposeStreamProviderRef<List<MealPlan>>;
String _$mealPlanByIdHash() => r'b79427c6fe2fed650f52c3735b7804a8dd1c32d5';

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

/// See also [mealPlanById].
@ProviderFor(mealPlanById)
const mealPlanByIdProvider = MealPlanByIdFamily();

/// See also [mealPlanById].
class MealPlanByIdFamily extends Family<AsyncValue<MealPlan?>> {
  /// See also [mealPlanById].
  const MealPlanByIdFamily();

  /// See also [mealPlanById].
  MealPlanByIdProvider call(String id) {
    return MealPlanByIdProvider(id);
  }

  @override
  MealPlanByIdProvider getProviderOverride(
    covariant MealPlanByIdProvider provider,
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
  String? get name => r'mealPlanByIdProvider';
}

/// See also [mealPlanById].
class MealPlanByIdProvider extends AutoDisposeFutureProvider<MealPlan?> {
  /// See also [mealPlanById].
  MealPlanByIdProvider(String id)
    : this._internal(
        (ref) => mealPlanById(ref as MealPlanByIdRef, id),
        from: mealPlanByIdProvider,
        name: r'mealPlanByIdProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$mealPlanByIdHash,
        dependencies: MealPlanByIdFamily._dependencies,
        allTransitiveDependencies:
            MealPlanByIdFamily._allTransitiveDependencies,
        id: id,
      );

  MealPlanByIdProvider._internal(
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
    FutureOr<MealPlan?> Function(MealPlanByIdRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MealPlanByIdProvider._internal(
        (ref) => create(ref as MealPlanByIdRef),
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
  AutoDisposeFutureProviderElement<MealPlan?> createElement() {
    return _MealPlanByIdProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MealPlanByIdProvider && other.id == id;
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
mixin MealPlanByIdRef on AutoDisposeFutureProviderRef<MealPlan?> {
  /// The parameter `id` of this provider.
  String get id;
}

class _MealPlanByIdProviderElement
    extends AutoDisposeFutureProviderElement<MealPlan?>
    with MealPlanByIdRef {
  _MealPlanByIdProviderElement(super.provider);

  @override
  String get id => (origin as MealPlanByIdProvider).id;
}

String _$todayNutritionHash() => r'db47dd27fa34aa620c121f950fc9b9c86d6d78e3';

/// See also [todayNutrition].
@ProviderFor(todayNutrition)
final todayNutritionProvider =
    AutoDisposeFutureProvider<NutritionReport?>.internal(
      todayNutrition,
      name: r'todayNutritionProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$todayNutritionHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef TodayNutritionRef = AutoDisposeFutureProviderRef<NutritionReport?>;
String _$weeklyMealSummaryHash() => r'23448eb3dee89590855d3632d9b0ea402236dafe';

/// See also [weeklyMealSummary].
@ProviderFor(weeklyMealSummary)
final weeklyMealSummaryProvider =
    AutoDisposeProvider<WeeklyMealSummary>.internal(
      weeklyMealSummary,
      name: r'weeklyMealSummaryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$weeklyMealSummaryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WeeklyMealSummaryRef = AutoDisposeProviderRef<WeeklyMealSummary>;
String _$mealPlanNotifierHash() => r'5d9236ee1260501131a82b71e8f74d23ef92d5ea';

/// See also [MealPlanNotifier].
@ProviderFor(MealPlanNotifier)
final mealPlanNotifierProvider =
    AutoDisposeNotifierProvider<MealPlanNotifier, void>.internal(
      MealPlanNotifier.new,
      name: r'mealPlanNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$mealPlanNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$MealPlanNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
