// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consumption_log_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$consumptionLogRepositoryHash() =>
    r'bd980624e29dedbade1bd1c8923733efdb797ed5';

/// Provides the [ConsumptionLogRepository] backed by Drift DAOs.
///
/// Copied from [consumptionLogRepository].
@ProviderFor(consumptionLogRepository)
final consumptionLogRepositoryProvider =
    AutoDisposeProvider<ConsumptionLogRepository>.internal(
      consumptionLogRepository,
      name: r'consumptionLogRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$consumptionLogRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConsumptionLogRepositoryRef =
    AutoDisposeProviderRef<ConsumptionLogRepository>;
String _$consumptionLogByDateHash() =>
    r'39994ff2145625fd878ac3885218503313b5d427';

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

/// Streams the list of [ConsumptionLog] entries for [date].
///
/// Copied from [consumptionLogByDate].
@ProviderFor(consumptionLogByDate)
const consumptionLogByDateProvider = ConsumptionLogByDateFamily();

/// Streams the list of [ConsumptionLog] entries for [date].
///
/// Copied from [consumptionLogByDate].
class ConsumptionLogByDateFamily
    extends Family<AsyncValue<List<ConsumptionLog>>> {
  /// Streams the list of [ConsumptionLog] entries for [date].
  ///
  /// Copied from [consumptionLogByDate].
  const ConsumptionLogByDateFamily();

  /// Streams the list of [ConsumptionLog] entries for [date].
  ///
  /// Copied from [consumptionLogByDate].
  ConsumptionLogByDateProvider call(DateTime date) {
    return ConsumptionLogByDateProvider(date);
  }

  @override
  ConsumptionLogByDateProvider getProviderOverride(
    covariant ConsumptionLogByDateProvider provider,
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
  String? get name => r'consumptionLogByDateProvider';
}

/// Streams the list of [ConsumptionLog] entries for [date].
///
/// Copied from [consumptionLogByDate].
class ConsumptionLogByDateProvider
    extends AutoDisposeStreamProvider<List<ConsumptionLog>> {
  /// Streams the list of [ConsumptionLog] entries for [date].
  ///
  /// Copied from [consumptionLogByDate].
  ConsumptionLogByDateProvider(DateTime date)
    : this._internal(
        (ref) => consumptionLogByDate(ref as ConsumptionLogByDateRef, date),
        from: consumptionLogByDateProvider,
        name: r'consumptionLogByDateProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$consumptionLogByDateHash,
        dependencies: ConsumptionLogByDateFamily._dependencies,
        allTransitiveDependencies:
            ConsumptionLogByDateFamily._allTransitiveDependencies,
        date: date,
      );

  ConsumptionLogByDateProvider._internal(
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
    Stream<List<ConsumptionLog>> Function(ConsumptionLogByDateRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ConsumptionLogByDateProvider._internal(
        (ref) => create(ref as ConsumptionLogByDateRef),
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
  AutoDisposeStreamProviderElement<List<ConsumptionLog>> createElement() {
    return _ConsumptionLogByDateProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ConsumptionLogByDateProvider && other.date == date;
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
mixin ConsumptionLogByDateRef
    on AutoDisposeStreamProviderRef<List<ConsumptionLog>> {
  /// The parameter `date` of this provider.
  DateTime get date;
}

class _ConsumptionLogByDateProviderElement
    extends AutoDisposeStreamProviderElement<List<ConsumptionLog>>
    with ConsumptionLogByDateRef {
  _ConsumptionLogByDateProviderElement(super.provider);

  @override
  DateTime get date => (origin as ConsumptionLogByDateProvider).date;
}

String _$isMealPlanEntryConsumedHash() =>
    r'fbe2879ec71f1f6a6a455c80752179a18ab21e78';

/// Streams whether a specific meal plan entry has been marked as consumed.
///
/// Copied from [isMealPlanEntryConsumed].
@ProviderFor(isMealPlanEntryConsumed)
const isMealPlanEntryConsumedProvider = IsMealPlanEntryConsumedFamily();

/// Streams whether a specific meal plan entry has been marked as consumed.
///
/// Copied from [isMealPlanEntryConsumed].
class IsMealPlanEntryConsumedFamily extends Family<AsyncValue<bool>> {
  /// Streams whether a specific meal plan entry has been marked as consumed.
  ///
  /// Copied from [isMealPlanEntryConsumed].
  const IsMealPlanEntryConsumedFamily();

  /// Streams whether a specific meal plan entry has been marked as consumed.
  ///
  /// Copied from [isMealPlanEntryConsumed].
  IsMealPlanEntryConsumedProvider call(String entryId) {
    return IsMealPlanEntryConsumedProvider(entryId);
  }

  @override
  IsMealPlanEntryConsumedProvider getProviderOverride(
    covariant IsMealPlanEntryConsumedProvider provider,
  ) {
    return call(provider.entryId);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'isMealPlanEntryConsumedProvider';
}

/// Streams whether a specific meal plan entry has been marked as consumed.
///
/// Copied from [isMealPlanEntryConsumed].
class IsMealPlanEntryConsumedProvider extends AutoDisposeStreamProvider<bool> {
  /// Streams whether a specific meal plan entry has been marked as consumed.
  ///
  /// Copied from [isMealPlanEntryConsumed].
  IsMealPlanEntryConsumedProvider(String entryId)
    : this._internal(
        (ref) =>
            isMealPlanEntryConsumed(ref as IsMealPlanEntryConsumedRef, entryId),
        from: isMealPlanEntryConsumedProvider,
        name: r'isMealPlanEntryConsumedProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$isMealPlanEntryConsumedHash,
        dependencies: IsMealPlanEntryConsumedFamily._dependencies,
        allTransitiveDependencies:
            IsMealPlanEntryConsumedFamily._allTransitiveDependencies,
        entryId: entryId,
      );

  IsMealPlanEntryConsumedProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.entryId,
  }) : super.internal();

  final String entryId;

  @override
  Override overrideWith(
    Stream<bool> Function(IsMealPlanEntryConsumedRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: IsMealPlanEntryConsumedProvider._internal(
        (ref) => create(ref as IsMealPlanEntryConsumedRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        entryId: entryId,
      ),
    );
  }

  @override
  AutoDisposeStreamProviderElement<bool> createElement() {
    return _IsMealPlanEntryConsumedProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is IsMealPlanEntryConsumedProvider && other.entryId == entryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, entryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin IsMealPlanEntryConsumedRef on AutoDisposeStreamProviderRef<bool> {
  /// The parameter `entryId` of this provider.
  String get entryId;
}

class _IsMealPlanEntryConsumedProviderElement
    extends AutoDisposeStreamProviderElement<bool>
    with IsMealPlanEntryConsumedRef {
  _IsMealPlanEntryConsumedProviderElement(super.provider);

  @override
  String get entryId => (origin as IsMealPlanEntryConsumedProvider).entryId;
}

String _$consumptionNutritionByDateHash() =>
    r'b930add3792bf9103a00d77e99537b1b6538335e';

/// Computes a [NutritionReport] by summing all consumption logs for [date].
///
/// Returns null if there are no logs for that day.
///
/// Copied from [consumptionNutritionByDate].
@ProviderFor(consumptionNutritionByDate)
const consumptionNutritionByDateProvider = ConsumptionNutritionByDateFamily();

/// Computes a [NutritionReport] by summing all consumption logs for [date].
///
/// Returns null if there are no logs for that day.
///
/// Copied from [consumptionNutritionByDate].
class ConsumptionNutritionByDateFamily
    extends Family<AsyncValue<NutritionReport?>> {
  /// Computes a [NutritionReport] by summing all consumption logs for [date].
  ///
  /// Returns null if there are no logs for that day.
  ///
  /// Copied from [consumptionNutritionByDate].
  const ConsumptionNutritionByDateFamily();

  /// Computes a [NutritionReport] by summing all consumption logs for [date].
  ///
  /// Returns null if there are no logs for that day.
  ///
  /// Copied from [consumptionNutritionByDate].
  ConsumptionNutritionByDateProvider call(DateTime date) {
    return ConsumptionNutritionByDateProvider(date);
  }

  @override
  ConsumptionNutritionByDateProvider getProviderOverride(
    covariant ConsumptionNutritionByDateProvider provider,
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
  String? get name => r'consumptionNutritionByDateProvider';
}

/// Computes a [NutritionReport] by summing all consumption logs for [date].
///
/// Returns null if there are no logs for that day.
///
/// Copied from [consumptionNutritionByDate].
class ConsumptionNutritionByDateProvider
    extends AutoDisposeFutureProvider<NutritionReport?> {
  /// Computes a [NutritionReport] by summing all consumption logs for [date].
  ///
  /// Returns null if there are no logs for that day.
  ///
  /// Copied from [consumptionNutritionByDate].
  ConsumptionNutritionByDateProvider(DateTime date)
    : this._internal(
        (ref) => consumptionNutritionByDate(
          ref as ConsumptionNutritionByDateRef,
          date,
        ),
        from: consumptionNutritionByDateProvider,
        name: r'consumptionNutritionByDateProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$consumptionNutritionByDateHash,
        dependencies: ConsumptionNutritionByDateFamily._dependencies,
        allTransitiveDependencies:
            ConsumptionNutritionByDateFamily._allTransitiveDependencies,
        date: date,
      );

  ConsumptionNutritionByDateProvider._internal(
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
    FutureOr<NutritionReport?> Function(ConsumptionNutritionByDateRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ConsumptionNutritionByDateProvider._internal(
        (ref) => create(ref as ConsumptionNutritionByDateRef),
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
    return _ConsumptionNutritionByDateProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ConsumptionNutritionByDateProvider && other.date == date;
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
mixin ConsumptionNutritionByDateRef
    on AutoDisposeFutureProviderRef<NutritionReport?> {
  /// The parameter `date` of this provider.
  DateTime get date;
}

class _ConsumptionNutritionByDateProviderElement
    extends AutoDisposeFutureProviderElement<NutritionReport?>
    with ConsumptionNutritionByDateRef {
  _ConsumptionNutritionByDateProviderElement(super.provider);

  @override
  DateTime get date => (origin as ConsumptionNutritionByDateProvider).date;
}

String _$consumptionHistoryHash() =>
    r'b38cb5bbaa08d65840d505ad2d67985eab01f278';

/// Returns [NutritionReport?] for each of the last [days] days (oldest first).
///
/// Null entries indicate days with no consumption logs.
///
/// Copied from [consumptionHistory].
@ProviderFor(consumptionHistory)
const consumptionHistoryProvider = ConsumptionHistoryFamily();

/// Returns [NutritionReport?] for each of the last [days] days (oldest first).
///
/// Null entries indicate days with no consumption logs.
///
/// Copied from [consumptionHistory].
class ConsumptionHistoryFamily
    extends Family<AsyncValue<List<NutritionReport?>>> {
  /// Returns [NutritionReport?] for each of the last [days] days (oldest first).
  ///
  /// Null entries indicate days with no consumption logs.
  ///
  /// Copied from [consumptionHistory].
  const ConsumptionHistoryFamily();

  /// Returns [NutritionReport?] for each of the last [days] days (oldest first).
  ///
  /// Null entries indicate days with no consumption logs.
  ///
  /// Copied from [consumptionHistory].
  ConsumptionHistoryProvider call(int days) {
    return ConsumptionHistoryProvider(days);
  }

  @override
  ConsumptionHistoryProvider getProviderOverride(
    covariant ConsumptionHistoryProvider provider,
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
  String? get name => r'consumptionHistoryProvider';
}

/// Returns [NutritionReport?] for each of the last [days] days (oldest first).
///
/// Null entries indicate days with no consumption logs.
///
/// Copied from [consumptionHistory].
class ConsumptionHistoryProvider
    extends AutoDisposeFutureProvider<List<NutritionReport?>> {
  /// Returns [NutritionReport?] for each of the last [days] days (oldest first).
  ///
  /// Null entries indicate days with no consumption logs.
  ///
  /// Copied from [consumptionHistory].
  ConsumptionHistoryProvider(int days)
    : this._internal(
        (ref) => consumptionHistory(ref as ConsumptionHistoryRef, days),
        from: consumptionHistoryProvider,
        name: r'consumptionHistoryProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$consumptionHistoryHash,
        dependencies: ConsumptionHistoryFamily._dependencies,
        allTransitiveDependencies:
            ConsumptionHistoryFamily._allTransitiveDependencies,
        days: days,
      );

  ConsumptionHistoryProvider._internal(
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
    FutureOr<List<NutritionReport?>> Function(ConsumptionHistoryRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ConsumptionHistoryProvider._internal(
        (ref) => create(ref as ConsumptionHistoryRef),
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
    return _ConsumptionHistoryProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ConsumptionHistoryProvider && other.days == days;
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
mixin ConsumptionHistoryRef
    on AutoDisposeFutureProviderRef<List<NutritionReport?>> {
  /// The parameter `days` of this provider.
  int get days;
}

class _ConsumptionHistoryProviderElement
    extends AutoDisposeFutureProviderElement<List<NutritionReport?>>
    with ConsumptionHistoryRef {
  _ConsumptionHistoryProviderElement(super.provider);

  @override
  int get days => (origin as ConsumptionHistoryProvider).days;
}

String _$consumptionWeeklyNutritionHash() =>
    r'00d936c84321a84269eeab0cfd2d447af11cb56d';

/// Returns consumption [NutritionReport?] for each day of the current
/// calendar week (Mon–Sun, oldest first, 7 entries).
///
/// Copied from [consumptionWeeklyNutrition].
@ProviderFor(consumptionWeeklyNutrition)
final consumptionWeeklyNutritionProvider =
    AutoDisposeFutureProvider<List<NutritionReport?>>.internal(
      consumptionWeeklyNutrition,
      name: r'consumptionWeeklyNutritionProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$consumptionWeeklyNutritionHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConsumptionWeeklyNutritionRef =
    AutoDisposeFutureProviderRef<List<NutritionReport?>>;
String _$consumptionMonthlyNutritionHash() =>
    r'47f861964172251d83e60881db1952e8d4dee429';

/// Returns consumption [NutritionReport?] for each day of the current month
/// (1st through today, oldest first).
///
/// Copied from [consumptionMonthlyNutrition].
@ProviderFor(consumptionMonthlyNutrition)
final consumptionMonthlyNutritionProvider =
    AutoDisposeFutureProvider<List<NutritionReport?>>.internal(
      consumptionMonthlyNutrition,
      name: r'consumptionMonthlyNutritionProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$consumptionMonthlyNutritionHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ConsumptionMonthlyNutritionRef =
    AutoDisposeFutureProviderRef<List<NutritionReport?>>;
String _$consumptionCalendarHash() =>
    r'b3f79e57887c3a4e60951d4cccb6f035273a6d45';

/// Maps each day in [year]/[month] to its total calorie intake.
///
/// Days without logs are omitted; callers should treat missing keys as 0.
///
/// Copied from [consumptionCalendar].
@ProviderFor(consumptionCalendar)
const consumptionCalendarProvider = ConsumptionCalendarFamily();

/// Maps each day in [year]/[month] to its total calorie intake.
///
/// Days without logs are omitted; callers should treat missing keys as 0.
///
/// Copied from [consumptionCalendar].
class ConsumptionCalendarFamily
    extends Family<AsyncValue<Map<DateTime, double>>> {
  /// Maps each day in [year]/[month] to its total calorie intake.
  ///
  /// Days without logs are omitted; callers should treat missing keys as 0.
  ///
  /// Copied from [consumptionCalendar].
  const ConsumptionCalendarFamily();

  /// Maps each day in [year]/[month] to its total calorie intake.
  ///
  /// Days without logs are omitted; callers should treat missing keys as 0.
  ///
  /// Copied from [consumptionCalendar].
  ConsumptionCalendarProvider call(int year, int month) {
    return ConsumptionCalendarProvider(year, month);
  }

  @override
  ConsumptionCalendarProvider getProviderOverride(
    covariant ConsumptionCalendarProvider provider,
  ) {
    return call(provider.year, provider.month);
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'consumptionCalendarProvider';
}

/// Maps each day in [year]/[month] to its total calorie intake.
///
/// Days without logs are omitted; callers should treat missing keys as 0.
///
/// Copied from [consumptionCalendar].
class ConsumptionCalendarProvider
    extends AutoDisposeFutureProvider<Map<DateTime, double>> {
  /// Maps each day in [year]/[month] to its total calorie intake.
  ///
  /// Days without logs are omitted; callers should treat missing keys as 0.
  ///
  /// Copied from [consumptionCalendar].
  ConsumptionCalendarProvider(int year, int month)
    : this._internal(
        (ref) =>
            consumptionCalendar(ref as ConsumptionCalendarRef, year, month),
        from: consumptionCalendarProvider,
        name: r'consumptionCalendarProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$consumptionCalendarHash,
        dependencies: ConsumptionCalendarFamily._dependencies,
        allTransitiveDependencies:
            ConsumptionCalendarFamily._allTransitiveDependencies,
        year: year,
        month: month,
      );

  ConsumptionCalendarProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.year,
    required this.month,
  }) : super.internal();

  final int year;
  final int month;

  @override
  Override overrideWith(
    FutureOr<Map<DateTime, double>> Function(ConsumptionCalendarRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: ConsumptionCalendarProvider._internal(
        (ref) => create(ref as ConsumptionCalendarRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        year: year,
        month: month,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<Map<DateTime, double>> createElement() {
    return _ConsumptionCalendarProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is ConsumptionCalendarProvider &&
        other.year == year &&
        other.month == month;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, year.hashCode);
    hash = _SystemHash.combine(hash, month.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin ConsumptionCalendarRef
    on AutoDisposeFutureProviderRef<Map<DateTime, double>> {
  /// The parameter `year` of this provider.
  int get year;

  /// The parameter `month` of this provider.
  int get month;
}

class _ConsumptionCalendarProviderElement
    extends AutoDisposeFutureProviderElement<Map<DateTime, double>>
    with ConsumptionCalendarRef {
  _ConsumptionCalendarProviderElement(super.provider);

  @override
  int get year => (origin as ConsumptionCalendarProvider).year;
  @override
  int get month => (origin as ConsumptionCalendarProvider).month;
}

String _$nutritionReportModeNotifierHash() =>
    r'9e6d442496bd8e7bf78e76e1a64e04c7214dd19f';

/// Holds the current [NutritionReportMode] selection.
///
/// Defaults to [NutritionReportMode.plan] so the existing plan view is shown
/// on first launch.
///
/// Copied from [NutritionReportModeNotifier].
@ProviderFor(NutritionReportModeNotifier)
final nutritionReportModeNotifierProvider =
    AutoDisposeNotifierProvider<
      NutritionReportModeNotifier,
      NutritionReportMode
    >.internal(
      NutritionReportModeNotifier.new,
      name: r'nutritionReportModeNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$nutritionReportModeNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$NutritionReportModeNotifier =
    AutoDisposeNotifier<NutritionReportMode>;
String _$consumptionLogNotifierHash() =>
    r'a9618a817e49283d2f6e18071057dec25a09a721';

/// Handles all write operations for consumption logs.
///
/// After each mutation the relevant providers are invalidated so the UI
/// rebuilds automatically.
///
/// Copied from [ConsumptionLogNotifier].
@ProviderFor(ConsumptionLogNotifier)
final consumptionLogNotifierProvider =
    AutoDisposeNotifierProvider<ConsumptionLogNotifier, void>.internal(
      ConsumptionLogNotifier.new,
      name: r'consumptionLogNotifierProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$consumptionLogNotifierHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ConsumptionLogNotifier = AutoDisposeNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
