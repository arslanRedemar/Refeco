// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_nutrition_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$UserNutritionGoal {
  /// Nutrient identifier (e.g. 'calories', 'sodium', 'protein').
  String get nutrientKey => throw _privateConstructorUsedError;

  /// The user-chosen target value in the nutrient's native unit.
  double get customGoalValue => throw _privateConstructorUsedError;

  /// Whether this override is currently active.
  bool get isEnabled => throw _privateConstructorUsedError;

  /// Timestamp of the last modification.
  DateTime get updatedAt => throw _privateConstructorUsedError;

  /// Create a copy of UserNutritionGoal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserNutritionGoalCopyWith<UserNutritionGoal> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserNutritionGoalCopyWith<$Res> {
  factory $UserNutritionGoalCopyWith(
    UserNutritionGoal value,
    $Res Function(UserNutritionGoal) then,
  ) = _$UserNutritionGoalCopyWithImpl<$Res, UserNutritionGoal>;
  @useResult
  $Res call({
    String nutrientKey,
    double customGoalValue,
    bool isEnabled,
    DateTime updatedAt,
  });
}

/// @nodoc
class _$UserNutritionGoalCopyWithImpl<$Res, $Val extends UserNutritionGoal>
    implements $UserNutritionGoalCopyWith<$Res> {
  _$UserNutritionGoalCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserNutritionGoal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nutrientKey = null,
    Object? customGoalValue = null,
    Object? isEnabled = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _value.copyWith(
            nutrientKey: null == nutrientKey
                ? _value.nutrientKey
                : nutrientKey // ignore: cast_nullable_to_non_nullable
                      as String,
            customGoalValue: null == customGoalValue
                ? _value.customGoalValue
                : customGoalValue // ignore: cast_nullable_to_non_nullable
                      as double,
            isEnabled: null == isEnabled
                ? _value.isEnabled
                : isEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserNutritionGoalImplCopyWith<$Res>
    implements $UserNutritionGoalCopyWith<$Res> {
  factory _$$UserNutritionGoalImplCopyWith(
    _$UserNutritionGoalImpl value,
    $Res Function(_$UserNutritionGoalImpl) then,
  ) = __$$UserNutritionGoalImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String nutrientKey,
    double customGoalValue,
    bool isEnabled,
    DateTime updatedAt,
  });
}

/// @nodoc
class __$$UserNutritionGoalImplCopyWithImpl<$Res>
    extends _$UserNutritionGoalCopyWithImpl<$Res, _$UserNutritionGoalImpl>
    implements _$$UserNutritionGoalImplCopyWith<$Res> {
  __$$UserNutritionGoalImplCopyWithImpl(
    _$UserNutritionGoalImpl _value,
    $Res Function(_$UserNutritionGoalImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserNutritionGoal
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nutrientKey = null,
    Object? customGoalValue = null,
    Object? isEnabled = null,
    Object? updatedAt = null,
  }) {
    return _then(
      _$UserNutritionGoalImpl(
        nutrientKey: null == nutrientKey
            ? _value.nutrientKey
            : nutrientKey // ignore: cast_nullable_to_non_nullable
                  as String,
        customGoalValue: null == customGoalValue
            ? _value.customGoalValue
            : customGoalValue // ignore: cast_nullable_to_non_nullable
                  as double,
        isEnabled: null == isEnabled
            ? _value.isEnabled
            : isEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc

class _$UserNutritionGoalImpl implements _UserNutritionGoal {
  const _$UserNutritionGoalImpl({
    required this.nutrientKey,
    required this.customGoalValue,
    required this.isEnabled,
    required this.updatedAt,
  });

  /// Nutrient identifier (e.g. 'calories', 'sodium', 'protein').
  @override
  final String nutrientKey;

  /// The user-chosen target value in the nutrient's native unit.
  @override
  final double customGoalValue;

  /// Whether this override is currently active.
  @override
  final bool isEnabled;

  /// Timestamp of the last modification.
  @override
  final DateTime updatedAt;

  @override
  String toString() {
    return 'UserNutritionGoal(nutrientKey: $nutrientKey, customGoalValue: $customGoalValue, isEnabled: $isEnabled, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserNutritionGoalImpl &&
            (identical(other.nutrientKey, nutrientKey) ||
                other.nutrientKey == nutrientKey) &&
            (identical(other.customGoalValue, customGoalValue) ||
                other.customGoalValue == customGoalValue) &&
            (identical(other.isEnabled, isEnabled) ||
                other.isEnabled == isEnabled) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    nutrientKey,
    customGoalValue,
    isEnabled,
    updatedAt,
  );

  /// Create a copy of UserNutritionGoal
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserNutritionGoalImplCopyWith<_$UserNutritionGoalImpl> get copyWith =>
      __$$UserNutritionGoalImplCopyWithImpl<_$UserNutritionGoalImpl>(
        this,
        _$identity,
      );
}

abstract class _UserNutritionGoal implements UserNutritionGoal {
  const factory _UserNutritionGoal({
    required final String nutrientKey,
    required final double customGoalValue,
    required final bool isEnabled,
    required final DateTime updatedAt,
  }) = _$UserNutritionGoalImpl;

  /// Nutrient identifier (e.g. 'calories', 'sodium', 'protein').
  @override
  String get nutrientKey;

  /// The user-chosen target value in the nutrient's native unit.
  @override
  double get customGoalValue;

  /// Whether this override is currently active.
  @override
  bool get isEnabled;

  /// Timestamp of the last modification.
  @override
  DateTime get updatedAt;

  /// Create a copy of UserNutritionGoal
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserNutritionGoalImplCopyWith<_$UserNutritionGoalImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
