// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meal_plan_evaluation_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$mealPlanDayEvaluationHash() =>
    r'b38a9e5851e29b30ad902248ac130a3e3f51bf35';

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

/// [date] 날의 식단이 건강 프로필 영양 제한 기준을 얼마나 충족하는지 평가한다.
///
/// 내부적으로 [nutritionByDateProvider]로 식단 영양량을 합산하고,
/// [allRestrictionsProvider]의 활성 제한 기준과 비교해 결과를 반환한다.
///
/// 식사 데이터가 없거나 활성 제한이 없으면 빈 [DayNutritionEvaluation]을 반환한다.
///
/// Copied from [mealPlanDayEvaluation].
@ProviderFor(mealPlanDayEvaluation)
const mealPlanDayEvaluationProvider = MealPlanDayEvaluationFamily();

/// [date] 날의 식단이 건강 프로필 영양 제한 기준을 얼마나 충족하는지 평가한다.
///
/// 내부적으로 [nutritionByDateProvider]로 식단 영양량을 합산하고,
/// [allRestrictionsProvider]의 활성 제한 기준과 비교해 결과를 반환한다.
///
/// 식사 데이터가 없거나 활성 제한이 없으면 빈 [DayNutritionEvaluation]을 반환한다.
///
/// Copied from [mealPlanDayEvaluation].
class MealPlanDayEvaluationFamily
    extends Family<AsyncValue<DayNutritionEvaluation>> {
  /// [date] 날의 식단이 건강 프로필 영양 제한 기준을 얼마나 충족하는지 평가한다.
  ///
  /// 내부적으로 [nutritionByDateProvider]로 식단 영양량을 합산하고,
  /// [allRestrictionsProvider]의 활성 제한 기준과 비교해 결과를 반환한다.
  ///
  /// 식사 데이터가 없거나 활성 제한이 없으면 빈 [DayNutritionEvaluation]을 반환한다.
  ///
  /// Copied from [mealPlanDayEvaluation].
  const MealPlanDayEvaluationFamily();

  /// [date] 날의 식단이 건강 프로필 영양 제한 기준을 얼마나 충족하는지 평가한다.
  ///
  /// 내부적으로 [nutritionByDateProvider]로 식단 영양량을 합산하고,
  /// [allRestrictionsProvider]의 활성 제한 기준과 비교해 결과를 반환한다.
  ///
  /// 식사 데이터가 없거나 활성 제한이 없으면 빈 [DayNutritionEvaluation]을 반환한다.
  ///
  /// Copied from [mealPlanDayEvaluation].
  MealPlanDayEvaluationProvider call(DateTime date) {
    return MealPlanDayEvaluationProvider(date);
  }

  @override
  MealPlanDayEvaluationProvider getProviderOverride(
    covariant MealPlanDayEvaluationProvider provider,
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
  String? get name => r'mealPlanDayEvaluationProvider';
}

/// [date] 날의 식단이 건강 프로필 영양 제한 기준을 얼마나 충족하는지 평가한다.
///
/// 내부적으로 [nutritionByDateProvider]로 식단 영양량을 합산하고,
/// [allRestrictionsProvider]의 활성 제한 기준과 비교해 결과를 반환한다.
///
/// 식사 데이터가 없거나 활성 제한이 없으면 빈 [DayNutritionEvaluation]을 반환한다.
///
/// Copied from [mealPlanDayEvaluation].
class MealPlanDayEvaluationProvider
    extends AutoDisposeFutureProvider<DayNutritionEvaluation> {
  /// [date] 날의 식단이 건강 프로필 영양 제한 기준을 얼마나 충족하는지 평가한다.
  ///
  /// 내부적으로 [nutritionByDateProvider]로 식단 영양량을 합산하고,
  /// [allRestrictionsProvider]의 활성 제한 기준과 비교해 결과를 반환한다.
  ///
  /// 식사 데이터가 없거나 활성 제한이 없으면 빈 [DayNutritionEvaluation]을 반환한다.
  ///
  /// Copied from [mealPlanDayEvaluation].
  MealPlanDayEvaluationProvider(DateTime date)
    : this._internal(
        (ref) => mealPlanDayEvaluation(ref as MealPlanDayEvaluationRef, date),
        from: mealPlanDayEvaluationProvider,
        name: r'mealPlanDayEvaluationProvider',
        debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
            ? null
            : _$mealPlanDayEvaluationHash,
        dependencies: MealPlanDayEvaluationFamily._dependencies,
        allTransitiveDependencies:
            MealPlanDayEvaluationFamily._allTransitiveDependencies,
        date: date,
      );

  MealPlanDayEvaluationProvider._internal(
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
    FutureOr<DayNutritionEvaluation> Function(MealPlanDayEvaluationRef provider)
    create,
  ) {
    return ProviderOverride(
      origin: this,
      override: MealPlanDayEvaluationProvider._internal(
        (ref) => create(ref as MealPlanDayEvaluationRef),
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
  AutoDisposeFutureProviderElement<DayNutritionEvaluation> createElement() {
    return _MealPlanDayEvaluationProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is MealPlanDayEvaluationProvider && other.date == date;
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
mixin MealPlanDayEvaluationRef
    on AutoDisposeFutureProviderRef<DayNutritionEvaluation> {
  /// The parameter `date` of this provider.
  DateTime get date;
}

class _MealPlanDayEvaluationProviderElement
    extends AutoDisposeFutureProviderElement<DayNutritionEvaluation>
    with MealPlanDayEvaluationRef {
  _MealPlanDayEvaluationProviderElement(super.provider);

  @override
  DateTime get date => (origin as MealPlanDayEvaluationProvider).date;
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
