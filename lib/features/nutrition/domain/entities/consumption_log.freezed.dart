// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'consumption_log.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ConsumptionLog {
  /// UUID primary key.
  String get id => throw _privateConstructorUsedError;

  /// Date of consumption (normalised to midnight of that day).
  DateTime get date => throw _privateConstructorUsedError;

  /// Meal type: breakfast / lunch / dinner / snack.
  String get mealType => throw _privateConstructorUsedError;

  /// Optional source recipe ID (null when entered manually without a recipe).
  String? get recipeId => throw _privateConstructorUsedError;

  /// Display name of the food item.
  String get recipeName => throw _privateConstructorUsedError;

  /// Number of servings consumed.
  double get servings => throw _privateConstructorUsedError;

  /// Optional link to the meal plan entry that created this log.
  String? get mealPlanEntryId =>
      throw _privateConstructorUsedError; // --- Nutrition snapshot (absolute values for [servings]) ---
  double get calories => throw _privateConstructorUsedError;
  double get carbohydrates => throw _privateConstructorUsedError;
  double get protein => throw _privateConstructorUsedError;
  double get fat => throw _privateConstructorUsedError;
  double get fiber => throw _privateConstructorUsedError;
  double get sugar => throw _privateConstructorUsedError;
  double get saturatedFat => throw _privateConstructorUsedError;
  double get sodium => throw _privateConstructorUsedError;
  double get potassium => throw _privateConstructorUsedError;
  double get calcium => throw _privateConstructorUsedError;
  double get iron => throw _privateConstructorUsedError;
  double get vitaminC => throw _privateConstructorUsedError;
  double get cholesterol => throw _privateConstructorUsedError;
  double get transFat => throw _privateConstructorUsedError;
  double get zinc => throw _privateConstructorUsedError;
  double get phosphorus => throw _privateConstructorUsedError;
  double get vitaminA => throw _privateConstructorUsedError;
  double get vitaminD => throw _privateConstructorUsedError;
  double get folate => throw _privateConstructorUsedError;
  double get vitaminB12 => throw _privateConstructorUsedError;

  /// Wall-clock timestamp when this log was recorded.
  DateTime get loggedAt => throw _privateConstructorUsedError;

  /// Create a copy of ConsumptionLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConsumptionLogCopyWith<ConsumptionLog> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConsumptionLogCopyWith<$Res> {
  factory $ConsumptionLogCopyWith(
    ConsumptionLog value,
    $Res Function(ConsumptionLog) then,
  ) = _$ConsumptionLogCopyWithImpl<$Res, ConsumptionLog>;
  @useResult
  $Res call({
    String id,
    DateTime date,
    String mealType,
    String? recipeId,
    String recipeName,
    double servings,
    String? mealPlanEntryId,
    double calories,
    double carbohydrates,
    double protein,
    double fat,
    double fiber,
    double sugar,
    double saturatedFat,
    double sodium,
    double potassium,
    double calcium,
    double iron,
    double vitaminC,
    double cholesterol,
    double transFat,
    double zinc,
    double phosphorus,
    double vitaminA,
    double vitaminD,
    double folate,
    double vitaminB12,
    DateTime loggedAt,
  });
}

/// @nodoc
class _$ConsumptionLogCopyWithImpl<$Res, $Val extends ConsumptionLog>
    implements $ConsumptionLogCopyWith<$Res> {
  _$ConsumptionLogCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConsumptionLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? mealType = null,
    Object? recipeId = freezed,
    Object? recipeName = null,
    Object? servings = null,
    Object? mealPlanEntryId = freezed,
    Object? calories = null,
    Object? carbohydrates = null,
    Object? protein = null,
    Object? fat = null,
    Object? fiber = null,
    Object? sugar = null,
    Object? saturatedFat = null,
    Object? sodium = null,
    Object? potassium = null,
    Object? calcium = null,
    Object? iron = null,
    Object? vitaminC = null,
    Object? cholesterol = null,
    Object? transFat = null,
    Object? zinc = null,
    Object? phosphorus = null,
    Object? vitaminA = null,
    Object? vitaminD = null,
    Object? folate = null,
    Object? vitaminB12 = null,
    Object? loggedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            mealType: null == mealType
                ? _value.mealType
                : mealType // ignore: cast_nullable_to_non_nullable
                      as String,
            recipeId: freezed == recipeId
                ? _value.recipeId
                : recipeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            recipeName: null == recipeName
                ? _value.recipeName
                : recipeName // ignore: cast_nullable_to_non_nullable
                      as String,
            servings: null == servings
                ? _value.servings
                : servings // ignore: cast_nullable_to_non_nullable
                      as double,
            mealPlanEntryId: freezed == mealPlanEntryId
                ? _value.mealPlanEntryId
                : mealPlanEntryId // ignore: cast_nullable_to_non_nullable
                      as String?,
            calories: null == calories
                ? _value.calories
                : calories // ignore: cast_nullable_to_non_nullable
                      as double,
            carbohydrates: null == carbohydrates
                ? _value.carbohydrates
                : carbohydrates // ignore: cast_nullable_to_non_nullable
                      as double,
            protein: null == protein
                ? _value.protein
                : protein // ignore: cast_nullable_to_non_nullable
                      as double,
            fat: null == fat
                ? _value.fat
                : fat // ignore: cast_nullable_to_non_nullable
                      as double,
            fiber: null == fiber
                ? _value.fiber
                : fiber // ignore: cast_nullable_to_non_nullable
                      as double,
            sugar: null == sugar
                ? _value.sugar
                : sugar // ignore: cast_nullable_to_non_nullable
                      as double,
            saturatedFat: null == saturatedFat
                ? _value.saturatedFat
                : saturatedFat // ignore: cast_nullable_to_non_nullable
                      as double,
            sodium: null == sodium
                ? _value.sodium
                : sodium // ignore: cast_nullable_to_non_nullable
                      as double,
            potassium: null == potassium
                ? _value.potassium
                : potassium // ignore: cast_nullable_to_non_nullable
                      as double,
            calcium: null == calcium
                ? _value.calcium
                : calcium // ignore: cast_nullable_to_non_nullable
                      as double,
            iron: null == iron
                ? _value.iron
                : iron // ignore: cast_nullable_to_non_nullable
                      as double,
            vitaminC: null == vitaminC
                ? _value.vitaminC
                : vitaminC // ignore: cast_nullable_to_non_nullable
                      as double,
            cholesterol: null == cholesterol
                ? _value.cholesterol
                : cholesterol // ignore: cast_nullable_to_non_nullable
                      as double,
            transFat: null == transFat
                ? _value.transFat
                : transFat // ignore: cast_nullable_to_non_nullable
                      as double,
            zinc: null == zinc
                ? _value.zinc
                : zinc // ignore: cast_nullable_to_non_nullable
                      as double,
            phosphorus: null == phosphorus
                ? _value.phosphorus
                : phosphorus // ignore: cast_nullable_to_non_nullable
                      as double,
            vitaminA: null == vitaminA
                ? _value.vitaminA
                : vitaminA // ignore: cast_nullable_to_non_nullable
                      as double,
            vitaminD: null == vitaminD
                ? _value.vitaminD
                : vitaminD // ignore: cast_nullable_to_non_nullable
                      as double,
            folate: null == folate
                ? _value.folate
                : folate // ignore: cast_nullable_to_non_nullable
                      as double,
            vitaminB12: null == vitaminB12
                ? _value.vitaminB12
                : vitaminB12 // ignore: cast_nullable_to_non_nullable
                      as double,
            loggedAt: null == loggedAt
                ? _value.loggedAt
                : loggedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConsumptionLogImplCopyWith<$Res>
    implements $ConsumptionLogCopyWith<$Res> {
  factory _$$ConsumptionLogImplCopyWith(
    _$ConsumptionLogImpl value,
    $Res Function(_$ConsumptionLogImpl) then,
  ) = __$$ConsumptionLogImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    DateTime date,
    String mealType,
    String? recipeId,
    String recipeName,
    double servings,
    String? mealPlanEntryId,
    double calories,
    double carbohydrates,
    double protein,
    double fat,
    double fiber,
    double sugar,
    double saturatedFat,
    double sodium,
    double potassium,
    double calcium,
    double iron,
    double vitaminC,
    double cholesterol,
    double transFat,
    double zinc,
    double phosphorus,
    double vitaminA,
    double vitaminD,
    double folate,
    double vitaminB12,
    DateTime loggedAt,
  });
}

/// @nodoc
class __$$ConsumptionLogImplCopyWithImpl<$Res>
    extends _$ConsumptionLogCopyWithImpl<$Res, _$ConsumptionLogImpl>
    implements _$$ConsumptionLogImplCopyWith<$Res> {
  __$$ConsumptionLogImplCopyWithImpl(
    _$ConsumptionLogImpl _value,
    $Res Function(_$ConsumptionLogImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConsumptionLog
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? date = null,
    Object? mealType = null,
    Object? recipeId = freezed,
    Object? recipeName = null,
    Object? servings = null,
    Object? mealPlanEntryId = freezed,
    Object? calories = null,
    Object? carbohydrates = null,
    Object? protein = null,
    Object? fat = null,
    Object? fiber = null,
    Object? sugar = null,
    Object? saturatedFat = null,
    Object? sodium = null,
    Object? potassium = null,
    Object? calcium = null,
    Object? iron = null,
    Object? vitaminC = null,
    Object? cholesterol = null,
    Object? transFat = null,
    Object? zinc = null,
    Object? phosphorus = null,
    Object? vitaminA = null,
    Object? vitaminD = null,
    Object? folate = null,
    Object? vitaminB12 = null,
    Object? loggedAt = null,
  }) {
    return _then(
      _$ConsumptionLogImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        mealType: null == mealType
            ? _value.mealType
            : mealType // ignore: cast_nullable_to_non_nullable
                  as String,
        recipeId: freezed == recipeId
            ? _value.recipeId
            : recipeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        recipeName: null == recipeName
            ? _value.recipeName
            : recipeName // ignore: cast_nullable_to_non_nullable
                  as String,
        servings: null == servings
            ? _value.servings
            : servings // ignore: cast_nullable_to_non_nullable
                  as double,
        mealPlanEntryId: freezed == mealPlanEntryId
            ? _value.mealPlanEntryId
            : mealPlanEntryId // ignore: cast_nullable_to_non_nullable
                  as String?,
        calories: null == calories
            ? _value.calories
            : calories // ignore: cast_nullable_to_non_nullable
                  as double,
        carbohydrates: null == carbohydrates
            ? _value.carbohydrates
            : carbohydrates // ignore: cast_nullable_to_non_nullable
                  as double,
        protein: null == protein
            ? _value.protein
            : protein // ignore: cast_nullable_to_non_nullable
                  as double,
        fat: null == fat
            ? _value.fat
            : fat // ignore: cast_nullable_to_non_nullable
                  as double,
        fiber: null == fiber
            ? _value.fiber
            : fiber // ignore: cast_nullable_to_non_nullable
                  as double,
        sugar: null == sugar
            ? _value.sugar
            : sugar // ignore: cast_nullable_to_non_nullable
                  as double,
        saturatedFat: null == saturatedFat
            ? _value.saturatedFat
            : saturatedFat // ignore: cast_nullable_to_non_nullable
                  as double,
        sodium: null == sodium
            ? _value.sodium
            : sodium // ignore: cast_nullable_to_non_nullable
                  as double,
        potassium: null == potassium
            ? _value.potassium
            : potassium // ignore: cast_nullable_to_non_nullable
                  as double,
        calcium: null == calcium
            ? _value.calcium
            : calcium // ignore: cast_nullable_to_non_nullable
                  as double,
        iron: null == iron
            ? _value.iron
            : iron // ignore: cast_nullable_to_non_nullable
                  as double,
        vitaminC: null == vitaminC
            ? _value.vitaminC
            : vitaminC // ignore: cast_nullable_to_non_nullable
                  as double,
        cholesterol: null == cholesterol
            ? _value.cholesterol
            : cholesterol // ignore: cast_nullable_to_non_nullable
                  as double,
        transFat: null == transFat
            ? _value.transFat
            : transFat // ignore: cast_nullable_to_non_nullable
                  as double,
        zinc: null == zinc
            ? _value.zinc
            : zinc // ignore: cast_nullable_to_non_nullable
                  as double,
        phosphorus: null == phosphorus
            ? _value.phosphorus
            : phosphorus // ignore: cast_nullable_to_non_nullable
                  as double,
        vitaminA: null == vitaminA
            ? _value.vitaminA
            : vitaminA // ignore: cast_nullable_to_non_nullable
                  as double,
        vitaminD: null == vitaminD
            ? _value.vitaminD
            : vitaminD // ignore: cast_nullable_to_non_nullable
                  as double,
        folate: null == folate
            ? _value.folate
            : folate // ignore: cast_nullable_to_non_nullable
                  as double,
        vitaminB12: null == vitaminB12
            ? _value.vitaminB12
            : vitaminB12 // ignore: cast_nullable_to_non_nullable
                  as double,
        loggedAt: null == loggedAt
            ? _value.loggedAt
            : loggedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$ConsumptionLogImpl extends _ConsumptionLog {
  const _$ConsumptionLogImpl({
    required this.id,
    required this.date,
    required this.mealType,
    this.recipeId,
    required this.recipeName,
    this.servings = 1.0,
    this.mealPlanEntryId,
    this.calories = 0.0,
    this.carbohydrates = 0.0,
    this.protein = 0.0,
    this.fat = 0.0,
    this.fiber = 0.0,
    this.sugar = 0.0,
    this.saturatedFat = 0.0,
    this.sodium = 0.0,
    this.potassium = 0.0,
    this.calcium = 0.0,
    this.iron = 0.0,
    this.vitaminC = 0.0,
    this.cholesterol = 0.0,
    this.transFat = 0.0,
    this.zinc = 0.0,
    this.phosphorus = 0.0,
    this.vitaminA = 0.0,
    this.vitaminD = 0.0,
    this.folate = 0.0,
    this.vitaminB12 = 0.0,
    required this.loggedAt,
  }) : super._();

  /// UUID primary key.
  @override
  final String id;

  /// Date of consumption (normalised to midnight of that day).
  @override
  final DateTime date;

  /// Meal type: breakfast / lunch / dinner / snack.
  @override
  final String mealType;

  /// Optional source recipe ID (null when entered manually without a recipe).
  @override
  final String? recipeId;

  /// Display name of the food item.
  @override
  final String recipeName;

  /// Number of servings consumed.
  @override
  @JsonKey()
  final double servings;

  /// Optional link to the meal plan entry that created this log.
  @override
  final String? mealPlanEntryId;
  // --- Nutrition snapshot (absolute values for [servings]) ---
  @override
  @JsonKey()
  final double calories;
  @override
  @JsonKey()
  final double carbohydrates;
  @override
  @JsonKey()
  final double protein;
  @override
  @JsonKey()
  final double fat;
  @override
  @JsonKey()
  final double fiber;
  @override
  @JsonKey()
  final double sugar;
  @override
  @JsonKey()
  final double saturatedFat;
  @override
  @JsonKey()
  final double sodium;
  @override
  @JsonKey()
  final double potassium;
  @override
  @JsonKey()
  final double calcium;
  @override
  @JsonKey()
  final double iron;
  @override
  @JsonKey()
  final double vitaminC;
  @override
  @JsonKey()
  final double cholesterol;
  @override
  @JsonKey()
  final double transFat;
  @override
  @JsonKey()
  final double zinc;
  @override
  @JsonKey()
  final double phosphorus;
  @override
  @JsonKey()
  final double vitaminA;
  @override
  @JsonKey()
  final double vitaminD;
  @override
  @JsonKey()
  final double folate;
  @override
  @JsonKey()
  final double vitaminB12;

  /// Wall-clock timestamp when this log was recorded.
  @override
  final DateTime loggedAt;

  @override
  String toString() {
    return 'ConsumptionLog(id: $id, date: $date, mealType: $mealType, recipeId: $recipeId, recipeName: $recipeName, servings: $servings, mealPlanEntryId: $mealPlanEntryId, calories: $calories, carbohydrates: $carbohydrates, protein: $protein, fat: $fat, fiber: $fiber, sugar: $sugar, saturatedFat: $saturatedFat, sodium: $sodium, potassium: $potassium, calcium: $calcium, iron: $iron, vitaminC: $vitaminC, cholesterol: $cholesterol, transFat: $transFat, zinc: $zinc, phosphorus: $phosphorus, vitaminA: $vitaminA, vitaminD: $vitaminD, folate: $folate, vitaminB12: $vitaminB12, loggedAt: $loggedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConsumptionLogImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.mealType, mealType) ||
                other.mealType == mealType) &&
            (identical(other.recipeId, recipeId) ||
                other.recipeId == recipeId) &&
            (identical(other.recipeName, recipeName) ||
                other.recipeName == recipeName) &&
            (identical(other.servings, servings) ||
                other.servings == servings) &&
            (identical(other.mealPlanEntryId, mealPlanEntryId) ||
                other.mealPlanEntryId == mealPlanEntryId) &&
            (identical(other.calories, calories) ||
                other.calories == calories) &&
            (identical(other.carbohydrates, carbohydrates) ||
                other.carbohydrates == carbohydrates) &&
            (identical(other.protein, protein) || other.protein == protein) &&
            (identical(other.fat, fat) || other.fat == fat) &&
            (identical(other.fiber, fiber) || other.fiber == fiber) &&
            (identical(other.sugar, sugar) || other.sugar == sugar) &&
            (identical(other.saturatedFat, saturatedFat) ||
                other.saturatedFat == saturatedFat) &&
            (identical(other.sodium, sodium) || other.sodium == sodium) &&
            (identical(other.potassium, potassium) ||
                other.potassium == potassium) &&
            (identical(other.calcium, calcium) || other.calcium == calcium) &&
            (identical(other.iron, iron) || other.iron == iron) &&
            (identical(other.vitaminC, vitaminC) ||
                other.vitaminC == vitaminC) &&
            (identical(other.cholesterol, cholesterol) ||
                other.cholesterol == cholesterol) &&
            (identical(other.transFat, transFat) ||
                other.transFat == transFat) &&
            (identical(other.zinc, zinc) || other.zinc == zinc) &&
            (identical(other.phosphorus, phosphorus) ||
                other.phosphorus == phosphorus) &&
            (identical(other.vitaminA, vitaminA) ||
                other.vitaminA == vitaminA) &&
            (identical(other.vitaminD, vitaminD) ||
                other.vitaminD == vitaminD) &&
            (identical(other.folate, folate) || other.folate == folate) &&
            (identical(other.vitaminB12, vitaminB12) ||
                other.vitaminB12 == vitaminB12) &&
            (identical(other.loggedAt, loggedAt) ||
                other.loggedAt == loggedAt));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    id,
    date,
    mealType,
    recipeId,
    recipeName,
    servings,
    mealPlanEntryId,
    calories,
    carbohydrates,
    protein,
    fat,
    fiber,
    sugar,
    saturatedFat,
    sodium,
    potassium,
    calcium,
    iron,
    vitaminC,
    cholesterol,
    transFat,
    zinc,
    phosphorus,
    vitaminA,
    vitaminD,
    folate,
    vitaminB12,
    loggedAt,
  ]);

  /// Create a copy of ConsumptionLog
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConsumptionLogImplCopyWith<_$ConsumptionLogImpl> get copyWith =>
      __$$ConsumptionLogImplCopyWithImpl<_$ConsumptionLogImpl>(
        this,
        _$identity,
      );
}

abstract class _ConsumptionLog extends ConsumptionLog {
  const factory _ConsumptionLog({
    required final String id,
    required final DateTime date,
    required final String mealType,
    final String? recipeId,
    required final String recipeName,
    final double servings,
    final String? mealPlanEntryId,
    final double calories,
    final double carbohydrates,
    final double protein,
    final double fat,
    final double fiber,
    final double sugar,
    final double saturatedFat,
    final double sodium,
    final double potassium,
    final double calcium,
    final double iron,
    final double vitaminC,
    final double cholesterol,
    final double transFat,
    final double zinc,
    final double phosphorus,
    final double vitaminA,
    final double vitaminD,
    final double folate,
    final double vitaminB12,
    required final DateTime loggedAt,
  }) = _$ConsumptionLogImpl;
  const _ConsumptionLog._() : super._();

  /// UUID primary key.
  @override
  String get id;

  /// Date of consumption (normalised to midnight of that day).
  @override
  DateTime get date;

  /// Meal type: breakfast / lunch / dinner / snack.
  @override
  String get mealType;

  /// Optional source recipe ID (null when entered manually without a recipe).
  @override
  String? get recipeId;

  /// Display name of the food item.
  @override
  String get recipeName;

  /// Number of servings consumed.
  @override
  double get servings;

  /// Optional link to the meal plan entry that created this log.
  @override
  String? get mealPlanEntryId; // --- Nutrition snapshot (absolute values for [servings]) ---
  @override
  double get calories;
  @override
  double get carbohydrates;
  @override
  double get protein;
  @override
  double get fat;
  @override
  double get fiber;
  @override
  double get sugar;
  @override
  double get saturatedFat;
  @override
  double get sodium;
  @override
  double get potassium;
  @override
  double get calcium;
  @override
  double get iron;
  @override
  double get vitaminC;
  @override
  double get cholesterol;
  @override
  double get transFat;
  @override
  double get zinc;
  @override
  double get phosphorus;
  @override
  double get vitaminA;
  @override
  double get vitaminD;
  @override
  double get folate;
  @override
  double get vitaminB12;

  /// Wall-clock timestamp when this log was recorded.
  @override
  DateTime get loggedAt;

  /// Create a copy of ConsumptionLog
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConsumptionLogImplCopyWith<_$ConsumptionLogImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
