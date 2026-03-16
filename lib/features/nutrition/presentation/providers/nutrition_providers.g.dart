// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nutrition_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$nutritionGoalsHash() => r'1488c6a3f8c20a5b0946a9c7d218b17db7f5bc57';

/// Provides personalised daily nutrition goals.
///
/// If an active health profile exists with weight + height information,
/// TDEE-based goals are calculated with per-nutrient personalisation
/// for age, gender, weight, and health conditions.
/// Otherwise, default constants are used.
///
/// Copied from [nutritionGoals].
@ProviderFor(nutritionGoals)
final nutritionGoalsProvider =
    AutoDisposeFutureProvider<NutritionGoals>.internal(
      nutritionGoals,
      name: r'nutritionGoalsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$nutritionGoalsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef NutritionGoalsRef = AutoDisposeFutureProviderRef<NutritionGoals>;
String _$userNutritionGoalsHash() =>
    r'835d5f8437e87ade0fec9f8a8eba66af4c5d9d20';

/// Streams the list of user-defined nutrition goal overrides from the database.
///
/// Each item represents one nutrient whose goal the user has manually set.
/// Only items with [UserNutritionGoal.isEnabled] == true are applied by
/// [effectiveGoalsProvider].
///
/// Copied from [userNutritionGoals].
@ProviderFor(userNutritionGoals)
final userNutritionGoalsProvider =
    AutoDisposeStreamProvider<List<UserNutritionGoal>>.internal(
      userNutritionGoals,
      name: r'userNutritionGoalsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$userNutritionGoalsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserNutritionGoalsRef =
    AutoDisposeStreamProviderRef<List<UserNutritionGoal>>;
String _$effectiveGoalsHash() => r'a32749776238a1d2a4bc931c72291251e72d956e';

/// Provides the effective daily nutrition goals that are actually used in the UI.
///
/// User-defined overrides (from [userNutritionGoalsProvider]) with
/// [UserNutritionGoal.isEnabled] == true replace the corresponding profile-based
/// values from [nutritionGoalsProvider].
///
/// Copied from [effectiveGoals].
@ProviderFor(effectiveGoals)
final effectiveGoalsProvider =
    AutoDisposeFutureProvider<NutritionGoals>.internal(
      effectiveGoals,
      name: r'effectiveGoalsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$effectiveGoalsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef EffectiveGoalsRef = AutoDisposeFutureProviderRef<NutritionGoals>;
String _$nutrientStatusHash() => r'de88bb1098c6e87cc242ae61a371fa5687bf0b3d';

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

/// Returns the [NutrientStatus] for [nutrientKey] given the [actual] intake.
///
/// First checks disease-specific danger thresholds from the active health
/// profile; if a threshold is crossed the status is [NutrientStatus.diseaseCritical].
/// Otherwise the ratio of [actual] to the effective goal determines the status.
///
/// Copied from [nutrientStatus].
@ProviderFor(nutrientStatus)
const nutrientStatusProvider = NutrientStatusFamily();

/// Returns the [NutrientStatus] for [nutrientKey] given the [actual] intake.
///
/// First checks disease-specific danger thresholds from the active health
/// profile; if a threshold is crossed the status is [NutrientStatus.diseaseCritical].
/// Otherwise the ratio of [actual] to the effective goal determines the status.
///
/// Copied from [nutrientStatus].
class NutrientStatusFamily extends Family<AsyncValue<NutrientStatus>> {
  /// Returns the [NutrientStatus] for [nutrientKey] given the [actual] intake.
  ///
  /// First checks disease-specific danger thresholds from the active health
  /// profile; if a threshold is crossed the status is [NutrientStatus.diseaseCritical].
  /// Otherwise the ratio of [actual] to the effective goal determines the status.
  ///
  /// Copied from [nutrientStatus].
  const NutrientStatusFamily();

  /// Returns the [NutrientStatus] for [nutrientKey] given the [actual] intake.
  ///
  /// First checks disease-specific danger thresholds from the active health
  /// profile; if a threshold is crossed the status is [NutrientStatus.diseaseCritical].
  /// Otherwise the ratio of [actual] to the effective goal determines the status.
  ///
  /// Copied from [nutrientStatus].
  NutrientStatusProvider call(String nutrientKey, double actual) {
    return NutrientStatusProvider(nutrientKey, actual);
  }

  @override
  NutrientStatusProvider getProviderOverride(
    covariant NutrientStatusProvider provider,
  ) {
    return call(provider.nutrientKey, provider.actual);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'nutrientStatusProvider';
}

/// Returns the [NutrientStatus] for [nutrientKey] given the [actual] intake.
///
/// First checks disease-specific danger thresholds from the active health
/// profile; if a threshold is crossed the status is [NutrientStatus.diseaseCritical].
/// Otherwise the ratio of [actual] to the effective goal determines the status.
///
/// Copied from [nutrientStatus].
class NutrientStatusProvider extends AutoDisposeFutureProvider<NutrientStatus> {
  /// Returns the [NutrientStatus] for [nutrientKey] given the [actual] intake.
  ///
  /// First checks disease-specific danger thresholds from the active health
  /// profile; if a threshold is crossed the status is [NutrientStatus.diseaseCritical].
  /// Otherwise the ratio of [actual] to the effective goal determines the status.
  ///
  /// Copied from [nutrientStatus].
  NutrientStatusProvider(String nutrientKey, double actual)
    : this._internal(
        (ref) => nutrientStatus(ref as NutrientStatusRef, nutrientKey, actual),
        from: nutrientStatusProvider,
        name: r'nutrientStatusProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$nutrientStatusHash,
        dependencies: NutrientStatusFamily._dependencies,
        allTransitiveDependencies:
            NutrientStatusFamily._allTransitiveDependencies,
        nutrientKey: nutrientKey,
        actual: actual,
      );

  NutrientStatusProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.nutrientKey,
    required this.actual,
  }) : super.internal();

  final String nutrientKey;
  final double actual;

  @override
  Override overrideWith(
    FutureOr<NutrientStatus> Function(NutrientStatusRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: NutrientStatusProvider._internal(
        (ref) => create(ref as NutrientStatusRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        nutrientKey: nutrientKey,
        actual: actual,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<NutrientStatus> createElement() {
    return _NutrientStatusProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is NutrientStatusProvider &&
        other.nutrientKey == nutrientKey &&
        other.actual == actual;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, nutrientKey.hashCode);
    hash = _SystemHash.combine(hash, actual.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin NutrientStatusRef on AutoDisposeFutureProviderRef<NutrientStatus> {
  /// The parameter `nutrientKey` of this provider.
  String get nutrientKey;

  /// The parameter `actual` of this provider.
  double get actual;
}

class _NutrientStatusProviderElement
    extends AutoDisposeFutureProviderElement<NutrientStatus>
    with NutrientStatusRef {
  _NutrientStatusProviderElement(super.provider);

  @override
  String get nutrientKey => (origin as NutrientStatusProvider).nutrientKey;
  @override
  double get actual => (origin as NutrientStatusProvider).actual;
}

String _$diseaseAlertsHash() => r'6cb121979af7b06dbbd01665ec16ef5c47a58efd';

/// Returns the list of [NutrientAlert]s for today's nutrition intake.
///
/// An alert is generated for each disease-nutrient pair whose threshold
/// has been crossed based on the active health profile's conditions.
///
/// Copied from [diseaseAlerts].
@ProviderFor(diseaseAlerts)
final diseaseAlertsProvider =
    AutoDisposeFutureProvider<List<NutrientAlert>>.internal(
      diseaseAlerts,
      name: r'diseaseAlertsProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$diseaseAlertsHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DiseaseAlertsRef = AutoDisposeFutureProviderRef<List<NutrientAlert>>;
String _$nutritionByDateHash() => r'2e7adfe11eb383ca9fe87a462ceb2806621e0be1';

/// Computes the [NutritionReport] for a specific date by summing nutrition data
/// from all meal plan entries that fall on that date.
///
/// Copied from [nutritionByDate].
@ProviderFor(nutritionByDate)
const nutritionByDateProvider = NutritionByDateFamily();

/// Computes the [NutritionReport] for a specific date by summing nutrition data
/// from all meal plan entries that fall on that date.
///
/// Copied from [nutritionByDate].
class NutritionByDateFamily extends Family<AsyncValue<NutritionReport?>> {
  /// Computes the [NutritionReport] for a specific date by summing nutrition data
  /// from all meal plan entries that fall on that date.
  ///
  /// Copied from [nutritionByDate].
  const NutritionByDateFamily();

  /// Computes the [NutritionReport] for a specific date by summing nutrition data
  /// from all meal plan entries that fall on that date.
  ///
  /// Copied from [nutritionByDate].
  NutritionByDateProvider call(DateTime date) {
    return NutritionByDateProvider(date);
  }

  @override
  NutritionByDateProvider getProviderOverride(
    covariant NutritionByDateProvider provider,
  ) {
    return call(provider.date);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'nutritionByDateProvider';
}

/// Computes the [NutritionReport] for a specific date by summing nutrition data
/// from all meal plan entries that fall on that date.
///
/// Copied from [nutritionByDate].
class NutritionByDateProvider
    extends AutoDisposeFutureProvider<NutritionReport?> {
  /// Computes the [NutritionReport] for a specific date by summing nutrition data
  /// from all meal plan entries that fall on that date.
  ///
  /// Copied from [nutritionByDate].
  NutritionByDateProvider(DateTime date)
    : this._internal(
        (ref) => nutritionByDate(ref as NutritionByDateRef, date),
        from: nutritionByDateProvider,
        name: r'nutritionByDateProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$nutritionByDateHash,
        dependencies: NutritionByDateFamily._dependencies,
        allTransitiveDependencies:
            NutritionByDateFamily._allTransitiveDependencies,
        date: date,
      );

  NutritionByDateProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.date,
  }) : super.internal();

  final DateTime date;

  @override
  Override overrideWith(
    FutureOr<NutritionReport?> Function(NutritionByDateRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: NutritionByDateProvider._internal(
        (ref) => create(ref as NutritionByDateRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        date: date,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<NutritionReport?> createElement() {
    return _NutritionByDateProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is NutritionByDateProvider && other.date == date;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, date.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin NutritionByDateRef on AutoDisposeFutureProviderRef<NutritionReport?> {
  /// The parameter `date` of this provider.
  DateTime get date;
}

class _NutritionByDateProviderElement
    extends AutoDisposeFutureProviderElement<NutritionReport?>
    with NutritionByDateRef {
  _NutritionByDateProviderElement(super.provider);

  @override
  DateTime get date => (origin as NutritionByDateProvider).date;
}

String _$nutritionHistoryHash() => r'c6019ff2e392176170b4a9fabd76d6f31142935d';

/// Computes nutrition reports for the past [days] days (including today),
/// returning them in chronological order (oldest first).
///
/// Copied from [nutritionHistory].
@ProviderFor(nutritionHistory)
const nutritionHistoryProvider = NutritionHistoryFamily();

/// Computes nutrition reports for the past [days] days (including today),
/// returning them in chronological order (oldest first).
///
/// Copied from [nutritionHistory].
class NutritionHistoryFamily
    extends Family<AsyncValue<List<NutritionReport?>>> {
  /// Computes nutrition reports for the past [days] days (including today),
  /// returning them in chronological order (oldest first).
  ///
  /// Copied from [nutritionHistory].
  const NutritionHistoryFamily();

  /// Computes nutrition reports for the past [days] days (including today),
  /// returning them in chronological order (oldest first).
  ///
  /// Copied from [nutritionHistory].
  NutritionHistoryProvider call(int days) {
    return NutritionHistoryProvider(days);
  }

  @override
  NutritionHistoryProvider getProviderOverride(
    covariant NutritionHistoryProvider provider,
  ) {
    return call(provider.days);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'nutritionHistoryProvider';
}

/// Computes nutrition reports for the past [days] days (including today),
/// returning them in chronological order (oldest first).
///
/// Copied from [nutritionHistory].
class NutritionHistoryProvider
    extends AutoDisposeFutureProvider<List<NutritionReport?>> {
  /// Computes nutrition reports for the past [days] days (including today),
  /// returning them in chronological order (oldest first).
  ///
  /// Copied from [nutritionHistory].
  NutritionHistoryProvider(int days)
    : this._internal(
        (ref) => nutritionHistory(ref as NutritionHistoryRef, days),
        from: nutritionHistoryProvider,
        name: r'nutritionHistoryProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$nutritionHistoryHash,
        dependencies: NutritionHistoryFamily._dependencies,
        allTransitiveDependencies:
            NutritionHistoryFamily._allTransitiveDependencies,
        days: days,
      );

  NutritionHistoryProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.days,
  }) : super.internal();

  final int days;

  @override
  Override overrideWith(
    FutureOr<List<NutritionReport?>> Function(NutritionHistoryRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: NutritionHistoryProvider._internal(
        (ref) => create(ref as NutritionHistoryRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        days: days,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<NutritionReport?>> createElement() {
    return _NutritionHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is NutritionHistoryProvider && other.days == days;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, days.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin NutritionHistoryRef
    on AutoDisposeFutureProviderRef<List<NutritionReport?>> {
  /// The parameter `days` of this provider.
  int get days;
}

class _NutritionHistoryProviderElement
    extends AutoDisposeFutureProviderElement<List<NutritionReport?>>
    with NutritionHistoryRef {
  _NutritionHistoryProviderElement(super.provider);

  @override
  int get days => (origin as NutritionHistoryProvider).days;
}

String _$weeklyAverageNutritionHash() =>
    r'cfeb5ed6b2552441f013a8172a9c5f2f90910dce';

/// Provides the weekly average [NutritionReport] (last 7 days).
///
/// Copied from [weeklyAverageNutrition].
@ProviderFor(weeklyAverageNutrition)
final weeklyAverageNutritionProvider =
    AutoDisposeFutureProvider<NutritionReport?>.internal(
      weeklyAverageNutrition,
      name: r'weeklyAverageNutritionProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$weeklyAverageNutritionHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef WeeklyAverageNutritionRef =
    AutoDisposeFutureProviderRef<NutritionReport?>;
String _$monthlyAverageNutritionHash() =>
    r'434beee5313bdb91530bd2f8ff741c13dffe1571';

/// Provides the monthly average [NutritionReport] (last 30 days).
///
/// Copied from [monthlyAverageNutrition].
@ProviderFor(monthlyAverageNutrition)
final monthlyAverageNutritionProvider =
    AutoDisposeFutureProvider<NutritionReport?>.internal(
      monthlyAverageNutrition,
      name: r'monthlyAverageNutritionProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$monthlyAverageNutritionHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MonthlyAverageNutritionRef =
    AutoDisposeFutureProviderRef<NutritionReport?>;
String _$nutritionGoalNotifierHash() =>
    r'b832895754277c95f233f390021bcc0acc5ab398';

/// Notifier that handles creating, updating, and deleting user-defined
/// nutrition goal overrides in the database.
///
/// After each write operation the effective goals are invalidated so that
/// all listening widgets rebuild with the latest values.
///
/// Copied from [NutritionGoalNotifier].
@ProviderFor(NutritionGoalNotifier)
final nutritionGoalNotifierProvider =
    AutoDisposeNotifierProvider<NutritionGoalNotifier, void>.internal(
      NutritionGoalNotifier.new,
      name: r'nutritionGoalNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$nutritionGoalNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$NutritionGoalNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
