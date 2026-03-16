// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'shopping_item.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$ShoppingItem {
  /// The canonical name of the ingredient (used as the aggregation key).
  String get ingredientName => throw _privateConstructorUsedError;

  /// Total quantity required across all active meal plan entries.
  double get requiredQuantity => throw _privateConstructorUsedError;

  /// Unit of measurement (e.g., g, ml, 개).
  String get unit => throw _privateConstructorUsedError;

  /// Whether the ingredient is currently available in the fridge.
  bool get inFridge => throw _privateConstructorUsedError;

  /// Names of the recipes that require this ingredient.
  List<String> get recipeNames => throw _privateConstructorUsedError;

  /// Estimated total cost in Korean Won (₩) for [requiredQuantity].
  ///
  /// Null when no price data could be found or calculated.
  double? get estimatedCost => throw _privateConstructorUsedError;

  /// True when [estimatedCost] was calculated using the fallback price
  /// (500 KRW per 100 g) because no matching entry was found in the
  /// ingredient price database.
  bool get isEstimated => throw _privateConstructorUsedError;

  /// Create a copy of ShoppingItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ShoppingItemCopyWith<ShoppingItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShoppingItemCopyWith<$Res> {
  factory $ShoppingItemCopyWith(
    ShoppingItem value,
    $Res Function(ShoppingItem) then,
  ) = _$ShoppingItemCopyWithImpl<$Res, ShoppingItem>;
  @useResult
  $Res call({
    String ingredientName,
    double requiredQuantity,
    String unit,
    bool inFridge,
    List<String> recipeNames,
    double? estimatedCost,
    bool isEstimated,
  });
}

/// @nodoc
class _$ShoppingItemCopyWithImpl<$Res, $Val extends ShoppingItem>
    implements $ShoppingItemCopyWith<$Res> {
  _$ShoppingItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ShoppingItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ingredientName = null,
    Object? requiredQuantity = null,
    Object? unit = null,
    Object? inFridge = null,
    Object? recipeNames = null,
    Object? estimatedCost = freezed,
    Object? isEstimated = null,
  }) {
    return _then(
      _value.copyWith(
            ingredientName: null == ingredientName
                ? _value.ingredientName
                : ingredientName // ignore: cast_nullable_to_non_nullable
                      as String,
            requiredQuantity: null == requiredQuantity
                ? _value.requiredQuantity
                : requiredQuantity // ignore: cast_nullable_to_non_nullable
                      as double,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            inFridge: null == inFridge
                ? _value.inFridge
                : inFridge // ignore: cast_nullable_to_non_nullable
                      as bool,
            recipeNames: null == recipeNames
                ? _value.recipeNames
                : recipeNames // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            estimatedCost: freezed == estimatedCost
                ? _value.estimatedCost
                : estimatedCost // ignore: cast_nullable_to_non_nullable
                      as double?,
            isEstimated: null == isEstimated
                ? _value.isEstimated
                : isEstimated // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ShoppingItemImplCopyWith<$Res>
    implements $ShoppingItemCopyWith<$Res> {
  factory _$$ShoppingItemImplCopyWith(
    _$ShoppingItemImpl value,
    $Res Function(_$ShoppingItemImpl) then,
  ) = __$$ShoppingItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String ingredientName,
    double requiredQuantity,
    String unit,
    bool inFridge,
    List<String> recipeNames,
    double? estimatedCost,
    bool isEstimated,
  });
}

/// @nodoc
class __$$ShoppingItemImplCopyWithImpl<$Res>
    extends _$ShoppingItemCopyWithImpl<$Res, _$ShoppingItemImpl>
    implements _$$ShoppingItemImplCopyWith<$Res> {
  __$$ShoppingItemImplCopyWithImpl(
    _$ShoppingItemImpl _value,
    $Res Function(_$ShoppingItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ShoppingItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ingredientName = null,
    Object? requiredQuantity = null,
    Object? unit = null,
    Object? inFridge = null,
    Object? recipeNames = null,
    Object? estimatedCost = freezed,
    Object? isEstimated = null,
  }) {
    return _then(
      _$ShoppingItemImpl(
        ingredientName: null == ingredientName
            ? _value.ingredientName
            : ingredientName // ignore: cast_nullable_to_non_nullable
                  as String,
        requiredQuantity: null == requiredQuantity
            ? _value.requiredQuantity
            : requiredQuantity // ignore: cast_nullable_to_non_nullable
                  as double,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        inFridge: null == inFridge
            ? _value.inFridge
            : inFridge // ignore: cast_nullable_to_non_nullable
                  as bool,
        recipeNames: null == recipeNames
            ? _value._recipeNames
            : recipeNames // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        estimatedCost: freezed == estimatedCost
            ? _value.estimatedCost
            : estimatedCost // ignore: cast_nullable_to_non_nullable
                  as double?,
        isEstimated: null == isEstimated
            ? _value.isEstimated
            : isEstimated // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$ShoppingItemImpl implements _ShoppingItem {
  const _$ShoppingItemImpl({
    required this.ingredientName,
    required this.requiredQuantity,
    required this.unit,
    required this.inFridge,
    required final List<String> recipeNames,
    this.estimatedCost,
    this.isEstimated = false,
  }) : _recipeNames = recipeNames;

  /// The canonical name of the ingredient (used as the aggregation key).
  @override
  final String ingredientName;

  /// Total quantity required across all active meal plan entries.
  @override
  final double requiredQuantity;

  /// Unit of measurement (e.g., g, ml, 개).
  @override
  final String unit;

  /// Whether the ingredient is currently available in the fridge.
  @override
  final bool inFridge;

  /// Names of the recipes that require this ingredient.
  final List<String> _recipeNames;

  /// Names of the recipes that require this ingredient.
  @override
  List<String> get recipeNames {
    if (_recipeNames is EqualUnmodifiableListView) return _recipeNames;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recipeNames);
  }

  /// Estimated total cost in Korean Won (₩) for [requiredQuantity].
  ///
  /// Null when no price data could be found or calculated.
  @override
  final double? estimatedCost;

  /// True when [estimatedCost] was calculated using the fallback price
  /// (500 KRW per 100 g) because no matching entry was found in the
  /// ingredient price database.
  @override
  @JsonKey()
  final bool isEstimated;

  @override
  String toString() {
    return 'ShoppingItem(ingredientName: $ingredientName, requiredQuantity: $requiredQuantity, unit: $unit, inFridge: $inFridge, recipeNames: $recipeNames, estimatedCost: $estimatedCost, isEstimated: $isEstimated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShoppingItemImpl &&
            (identical(other.ingredientName, ingredientName) ||
                other.ingredientName == ingredientName) &&
            (identical(other.requiredQuantity, requiredQuantity) ||
                other.requiredQuantity == requiredQuantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.inFridge, inFridge) ||
                other.inFridge == inFridge) &&
            const DeepCollectionEquality().equals(
              other._recipeNames,
              _recipeNames,
            ) &&
            (identical(other.estimatedCost, estimatedCost) ||
                other.estimatedCost == estimatedCost) &&
            (identical(other.isEstimated, isEstimated) ||
                other.isEstimated == isEstimated));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    ingredientName,
    requiredQuantity,
    unit,
    inFridge,
    const DeepCollectionEquality().hash(_recipeNames),
    estimatedCost,
    isEstimated,
  );

  /// Create a copy of ShoppingItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ShoppingItemImplCopyWith<_$ShoppingItemImpl> get copyWith =>
      __$$ShoppingItemImplCopyWithImpl<_$ShoppingItemImpl>(this, _$identity);
}

abstract class _ShoppingItem implements ShoppingItem {
  const factory _ShoppingItem({
    required final String ingredientName,
    required final double requiredQuantity,
    required final String unit,
    required final bool inFridge,
    required final List<String> recipeNames,
    final double? estimatedCost,
    final bool isEstimated,
  }) = _$ShoppingItemImpl;

  /// The canonical name of the ingredient (used as the aggregation key).
  @override
  String get ingredientName;

  /// Total quantity required across all active meal plan entries.
  @override
  double get requiredQuantity;

  /// Unit of measurement (e.g., g, ml, 개).
  @override
  String get unit;

  /// Whether the ingredient is currently available in the fridge.
  @override
  bool get inFridge;

  /// Names of the recipes that require this ingredient.
  @override
  List<String> get recipeNames;

  /// Estimated total cost in Korean Won (₩) for [requiredQuantity].
  ///
  /// Null when no price data could be found or calculated.
  @override
  double? get estimatedCost;

  /// True when [estimatedCost] was calculated using the fallback price
  /// (500 KRW per 100 g) because no matching entry was found in the
  /// ingredient price database.
  @override
  bool get isEstimated;

  /// Create a copy of ShoppingItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ShoppingItemImplCopyWith<_$ShoppingItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
