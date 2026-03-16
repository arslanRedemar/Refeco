// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fridge_leftover.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FridgeLeftover {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  DateTime get addedAt => throw _privateConstructorUsedError;
  DateTime get updatedAt => throw _privateConstructorUsedError;
  DateTime? get expirationDate => throw _privateConstructorUsedError;
  String get storageLocation => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;

  /// 레시피 연결 (optional). 설정 시 영양 계산에 해당 레시피 데이터 사용.
  String? get linkedRecipeId => throw _privateConstructorUsedError;

  /// 수동 입력 영양소 (레시피 미연결 시)
  double? get manualCalories => throw _privateConstructorUsedError;
  double? get manualProtein => throw _privateConstructorUsedError;
  double? get manualCarbohydrates => throw _privateConstructorUsedError;
  double? get manualFat => throw _privateConstructorUsedError;

  /// Create a copy of FridgeLeftover
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FridgeLeftoverCopyWith<FridgeLeftover> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FridgeLeftoverCopyWith<$Res> {
  factory $FridgeLeftoverCopyWith(
    FridgeLeftover value,
    $Res Function(FridgeLeftover) then,
  ) = _$FridgeLeftoverCopyWithImpl<$Res, FridgeLeftover>;
  @useResult
  $Res call({
    String id,
    String name,
    double quantity,
    String unit,
    DateTime addedAt,
    DateTime updatedAt,
    DateTime? expirationDate,
    String storageLocation,
    String? notes,
    String? linkedRecipeId,
    double? manualCalories,
    double? manualProtein,
    double? manualCarbohydrates,
    double? manualFat,
  });
}

/// @nodoc
class _$FridgeLeftoverCopyWithImpl<$Res, $Val extends FridgeLeftover>
    implements $FridgeLeftoverCopyWith<$Res> {
  _$FridgeLeftoverCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FridgeLeftover
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? addedAt = null,
    Object? updatedAt = null,
    Object? expirationDate = freezed,
    Object? storageLocation = null,
    Object? notes = freezed,
    Object? linkedRecipeId = freezed,
    Object? manualCalories = freezed,
    Object? manualProtein = freezed,
    Object? manualCarbohydrates = freezed,
    Object? manualFat = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as double,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            addedAt: null == addedAt
                ? _value.addedAt
                : addedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            expirationDate: freezed == expirationDate
                ? _value.expirationDate
                : expirationDate // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            storageLocation: null == storageLocation
                ? _value.storageLocation
                : storageLocation // ignore: cast_nullable_to_non_nullable
                      as String,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            linkedRecipeId: freezed == linkedRecipeId
                ? _value.linkedRecipeId
                : linkedRecipeId // ignore: cast_nullable_to_non_nullable
                      as String?,
            manualCalories: freezed == manualCalories
                ? _value.manualCalories
                : manualCalories // ignore: cast_nullable_to_non_nullable
                      as double?,
            manualProtein: freezed == manualProtein
                ? _value.manualProtein
                : manualProtein // ignore: cast_nullable_to_non_nullable
                      as double?,
            manualCarbohydrates: freezed == manualCarbohydrates
                ? _value.manualCarbohydrates
                : manualCarbohydrates // ignore: cast_nullable_to_non_nullable
                      as double?,
            manualFat: freezed == manualFat
                ? _value.manualFat
                : manualFat // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FridgeLeftoverImplCopyWith<$Res>
    implements $FridgeLeftoverCopyWith<$Res> {
  factory _$$FridgeLeftoverImplCopyWith(
    _$FridgeLeftoverImpl value,
    $Res Function(_$FridgeLeftoverImpl) then,
  ) = __$$FridgeLeftoverImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    double quantity,
    String unit,
    DateTime addedAt,
    DateTime updatedAt,
    DateTime? expirationDate,
    String storageLocation,
    String? notes,
    String? linkedRecipeId,
    double? manualCalories,
    double? manualProtein,
    double? manualCarbohydrates,
    double? manualFat,
  });
}

/// @nodoc
class __$$FridgeLeftoverImplCopyWithImpl<$Res>
    extends _$FridgeLeftoverCopyWithImpl<$Res, _$FridgeLeftoverImpl>
    implements _$$FridgeLeftoverImplCopyWith<$Res> {
  __$$FridgeLeftoverImplCopyWithImpl(
    _$FridgeLeftoverImpl _value,
    $Res Function(_$FridgeLeftoverImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FridgeLeftover
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? quantity = null,
    Object? unit = null,
    Object? addedAt = null,
    Object? updatedAt = null,
    Object? expirationDate = freezed,
    Object? storageLocation = null,
    Object? notes = freezed,
    Object? linkedRecipeId = freezed,
    Object? manualCalories = freezed,
    Object? manualProtein = freezed,
    Object? manualCarbohydrates = freezed,
    Object? manualFat = freezed,
  }) {
    return _then(
      _$FridgeLeftoverImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as double,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        addedAt: null == addedAt
            ? _value.addedAt
            : addedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        expirationDate: freezed == expirationDate
            ? _value.expirationDate
            : expirationDate // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        storageLocation: null == storageLocation
            ? _value.storageLocation
            : storageLocation // ignore: cast_nullable_to_non_nullable
                  as String,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        linkedRecipeId: freezed == linkedRecipeId
            ? _value.linkedRecipeId
            : linkedRecipeId // ignore: cast_nullable_to_non_nullable
                  as String?,
        manualCalories: freezed == manualCalories
            ? _value.manualCalories
            : manualCalories // ignore: cast_nullable_to_non_nullable
                  as double?,
        manualProtein: freezed == manualProtein
            ? _value.manualProtein
            : manualProtein // ignore: cast_nullable_to_non_nullable
                  as double?,
        manualCarbohydrates: freezed == manualCarbohydrates
            ? _value.manualCarbohydrates
            : manualCarbohydrates // ignore: cast_nullable_to_non_nullable
                  as double?,
        manualFat: freezed == manualFat
            ? _value.manualFat
            : manualFat // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc

class _$FridgeLeftoverImpl extends _FridgeLeftover {
  const _$FridgeLeftoverImpl({
    required this.id,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.addedAt,
    required this.updatedAt,
    this.expirationDate,
    this.storageLocation = 'refrigerator',
    this.notes,
    this.linkedRecipeId,
    this.manualCalories,
    this.manualProtein,
    this.manualCarbohydrates,
    this.manualFat,
  }) : super._();

  @override
  final String id;
  @override
  final String name;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final DateTime addedAt;
  @override
  final DateTime updatedAt;
  @override
  final DateTime? expirationDate;
  @override
  @JsonKey()
  final String storageLocation;
  @override
  final String? notes;

  /// 레시피 연결 (optional). 설정 시 영양 계산에 해당 레시피 데이터 사용.
  @override
  final String? linkedRecipeId;

  /// 수동 입력 영양소 (레시피 미연결 시)
  @override
  final double? manualCalories;
  @override
  final double? manualProtein;
  @override
  final double? manualCarbohydrates;
  @override
  final double? manualFat;

  @override
  String toString() {
    return 'FridgeLeftover(id: $id, name: $name, quantity: $quantity, unit: $unit, addedAt: $addedAt, updatedAt: $updatedAt, expirationDate: $expirationDate, storageLocation: $storageLocation, notes: $notes, linkedRecipeId: $linkedRecipeId, manualCalories: $manualCalories, manualProtein: $manualProtein, manualCarbohydrates: $manualCarbohydrates, manualFat: $manualFat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FridgeLeftoverImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.addedAt, addedAt) || other.addedAt == addedAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.expirationDate, expirationDate) ||
                other.expirationDate == expirationDate) &&
            (identical(other.storageLocation, storageLocation) ||
                other.storageLocation == storageLocation) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.linkedRecipeId, linkedRecipeId) ||
                other.linkedRecipeId == linkedRecipeId) &&
            (identical(other.manualCalories, manualCalories) ||
                other.manualCalories == manualCalories) &&
            (identical(other.manualProtein, manualProtein) ||
                other.manualProtein == manualProtein) &&
            (identical(other.manualCarbohydrates, manualCarbohydrates) ||
                other.manualCarbohydrates == manualCarbohydrates) &&
            (identical(other.manualFat, manualFat) ||
                other.manualFat == manualFat));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    quantity,
    unit,
    addedAt,
    updatedAt,
    expirationDate,
    storageLocation,
    notes,
    linkedRecipeId,
    manualCalories,
    manualProtein,
    manualCarbohydrates,
    manualFat,
  );

  /// Create a copy of FridgeLeftover
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FridgeLeftoverImplCopyWith<_$FridgeLeftoverImpl> get copyWith =>
      __$$FridgeLeftoverImplCopyWithImpl<_$FridgeLeftoverImpl>(
        this,
        _$identity,
      );
}

abstract class _FridgeLeftover extends FridgeLeftover {
  const factory _FridgeLeftover({
    required final String id,
    required final String name,
    required final double quantity,
    required final String unit,
    required final DateTime addedAt,
    required final DateTime updatedAt,
    final DateTime? expirationDate,
    final String storageLocation,
    final String? notes,
    final String? linkedRecipeId,
    final double? manualCalories,
    final double? manualProtein,
    final double? manualCarbohydrates,
    final double? manualFat,
  }) = _$FridgeLeftoverImpl;
  const _FridgeLeftover._() : super._();

  @override
  String get id;
  @override
  String get name;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  DateTime get addedAt;
  @override
  DateTime get updatedAt;
  @override
  DateTime? get expirationDate;
  @override
  String get storageLocation;
  @override
  String? get notes;

  /// 레시피 연결 (optional). 설정 시 영양 계산에 해당 레시피 데이터 사용.
  @override
  String? get linkedRecipeId;

  /// 수동 입력 영양소 (레시피 미연결 시)
  @override
  double? get manualCalories;
  @override
  double? get manualProtein;
  @override
  double? get manualCarbohydrates;
  @override
  double? get manualFat;

  /// Create a copy of FridgeLeftover
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FridgeLeftoverImplCopyWith<_$FridgeLeftoverImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
