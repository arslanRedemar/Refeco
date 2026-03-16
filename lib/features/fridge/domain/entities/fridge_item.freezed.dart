// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fridge_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FridgeItem {
  String get id => throw _privateConstructorUsedError;
  String get ingredientId => throw _privateConstructorUsedError;
  double get quantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  DateTime? get expirationDate => throw _privateConstructorUsedError;
  String get storageLocation => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime get addedAt => throw _privateConstructorUsedError;
  DateTime get updatedAt =>
      throw _privateConstructorUsedError; // 조인된 ingredient 정보
  Ingredient? get ingredient => throw _privateConstructorUsedError;

  /// Create a copy of FridgeItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FridgeItemCopyWith<FridgeItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FridgeItemCopyWith<$Res> {
  factory $FridgeItemCopyWith(
    FridgeItem value,
    $Res Function(FridgeItem) then,
  ) = _$FridgeItemCopyWithImpl<$Res, FridgeItem>;
  @useResult
  $Res call({
    String id,
    String ingredientId,
    double quantity,
    String unit,
    DateTime? expirationDate,
    String storageLocation,
    String? notes,
    DateTime addedAt,
    DateTime updatedAt,
    Ingredient? ingredient,
  });

  $IngredientCopyWith<$Res>? get ingredient;
}

/// @nodoc
class _$FridgeItemCopyWithImpl<$Res, $Val extends FridgeItem>
    implements $FridgeItemCopyWith<$Res> {
  _$FridgeItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FridgeItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ingredientId = null,
    Object? quantity = null,
    Object? unit = null,
    Object? expirationDate = freezed,
    Object? storageLocation = null,
    Object? notes = freezed,
    Object? addedAt = null,
    Object? updatedAt = null,
    Object? ingredient = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            ingredientId: null == ingredientId
                ? _value.ingredientId
                : ingredientId // ignore: cast_nullable_to_non_nullable
                      as String,
            quantity: null == quantity
                ? _value.quantity
                : quantity // ignore: cast_nullable_to_non_nullable
                      as double,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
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
            addedAt: null == addedAt
                ? _value.addedAt
                : addedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            updatedAt: null == updatedAt
                ? _value.updatedAt
                : updatedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            ingredient: freezed == ingredient
                ? _value.ingredient
                : ingredient // ignore: cast_nullable_to_non_nullable
                      as Ingredient?,
          )
          as $Val,
    );
  }

  /// Create a copy of FridgeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $IngredientCopyWith<$Res>? get ingredient {
    if (_value.ingredient == null) {
      return null;
    }

    return $IngredientCopyWith<$Res>(_value.ingredient!, (value) {
      return _then(_value.copyWith(ingredient: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$FridgeItemImplCopyWith<$Res>
    implements $FridgeItemCopyWith<$Res> {
  factory _$$FridgeItemImplCopyWith(
    _$FridgeItemImpl value,
    $Res Function(_$FridgeItemImpl) then,
  ) = __$$FridgeItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String ingredientId,
    double quantity,
    String unit,
    DateTime? expirationDate,
    String storageLocation,
    String? notes,
    DateTime addedAt,
    DateTime updatedAt,
    Ingredient? ingredient,
  });

  @override
  $IngredientCopyWith<$Res>? get ingredient;
}

/// @nodoc
class __$$FridgeItemImplCopyWithImpl<$Res>
    extends _$FridgeItemCopyWithImpl<$Res, _$FridgeItemImpl>
    implements _$$FridgeItemImplCopyWith<$Res> {
  __$$FridgeItemImplCopyWithImpl(
    _$FridgeItemImpl _value,
    $Res Function(_$FridgeItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FridgeItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ingredientId = null,
    Object? quantity = null,
    Object? unit = null,
    Object? expirationDate = freezed,
    Object? storageLocation = null,
    Object? notes = freezed,
    Object? addedAt = null,
    Object? updatedAt = null,
    Object? ingredient = freezed,
  }) {
    return _then(
      _$FridgeItemImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        ingredientId: null == ingredientId
            ? _value.ingredientId
            : ingredientId // ignore: cast_nullable_to_non_nullable
                  as String,
        quantity: null == quantity
            ? _value.quantity
            : quantity // ignore: cast_nullable_to_non_nullable
                  as double,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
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
        addedAt: null == addedAt
            ? _value.addedAt
            : addedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        updatedAt: null == updatedAt
            ? _value.updatedAt
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        ingredient: freezed == ingredient
            ? _value.ingredient
            : ingredient // ignore: cast_nullable_to_non_nullable
                  as Ingredient?,
      ),
    );
  }
}

/// @nodoc

class _$FridgeItemImpl extends _FridgeItem {
  const _$FridgeItemImpl({
    required this.id,
    required this.ingredientId,
    required this.quantity,
    required this.unit,
    this.expirationDate,
    this.storageLocation = 'refrigerator',
    this.notes,
    required this.addedAt,
    required this.updatedAt,
    this.ingredient,
  }) : super._();

  @override
  final String id;
  @override
  final String ingredientId;
  @override
  final double quantity;
  @override
  final String unit;
  @override
  final DateTime? expirationDate;
  @override
  @JsonKey()
  final String storageLocation;
  @override
  final String? notes;
  @override
  final DateTime addedAt;
  @override
  final DateTime updatedAt;
  // 조인된 ingredient 정보
  @override
  final Ingredient? ingredient;

  @override
  String toString() {
    return 'FridgeItem(id: $id, ingredientId: $ingredientId, quantity: $quantity, unit: $unit, expirationDate: $expirationDate, storageLocation: $storageLocation, notes: $notes, addedAt: $addedAt, updatedAt: $updatedAt, ingredient: $ingredient)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FridgeItemImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ingredientId, ingredientId) ||
                other.ingredientId == ingredientId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.expirationDate, expirationDate) ||
                other.expirationDate == expirationDate) &&
            (identical(other.storageLocation, storageLocation) ||
                other.storageLocation == storageLocation) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.addedAt, addedAt) || other.addedAt == addedAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.ingredient, ingredient) ||
                other.ingredient == ingredient));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    ingredientId,
    quantity,
    unit,
    expirationDate,
    storageLocation,
    notes,
    addedAt,
    updatedAt,
    ingredient,
  );

  /// Create a copy of FridgeItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FridgeItemImplCopyWith<_$FridgeItemImpl> get copyWith =>
      __$$FridgeItemImplCopyWithImpl<_$FridgeItemImpl>(this, _$identity);
}

abstract class _FridgeItem extends FridgeItem {
  const factory _FridgeItem({
    required final String id,
    required final String ingredientId,
    required final double quantity,
    required final String unit,
    final DateTime? expirationDate,
    final String storageLocation,
    final String? notes,
    required final DateTime addedAt,
    required final DateTime updatedAt,
    final Ingredient? ingredient,
  }) = _$FridgeItemImpl;
  const _FridgeItem._() : super._();

  @override
  String get id;
  @override
  String get ingredientId;
  @override
  double get quantity;
  @override
  String get unit;
  @override
  DateTime? get expirationDate;
  @override
  String get storageLocation;
  @override
  String? get notes;
  @override
  DateTime get addedAt;
  @override
  DateTime get updatedAt; // 조인된 ingredient 정보
  @override
  Ingredient? get ingredient;

  /// Create a copy of FridgeItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FridgeItemImplCopyWith<_$FridgeItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
