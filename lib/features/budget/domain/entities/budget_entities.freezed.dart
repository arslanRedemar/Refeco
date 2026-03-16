// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'budget_entities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$IngredientPrice {
  String get ingredientName => throw _privateConstructorUsedError;
  double get pricePerUnit => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  double get unitSize => throw _privateConstructorUsedError;
  bool get isUserDefined => throw _privateConstructorUsedError;

  /// Create a copy of IngredientPrice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IngredientPriceCopyWith<IngredientPrice> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IngredientPriceCopyWith<$Res> {
  factory $IngredientPriceCopyWith(
    IngredientPrice value,
    $Res Function(IngredientPrice) then,
  ) = _$IngredientPriceCopyWithImpl<$Res, IngredientPrice>;
  @useResult
  $Res call({
    String ingredientName,
    double pricePerUnit,
    String unit,
    double unitSize,
    bool isUserDefined,
  });
}

/// @nodoc
class _$IngredientPriceCopyWithImpl<$Res, $Val extends IngredientPrice>
    implements $IngredientPriceCopyWith<$Res> {
  _$IngredientPriceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IngredientPrice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ingredientName = null,
    Object? pricePerUnit = null,
    Object? unit = null,
    Object? unitSize = null,
    Object? isUserDefined = null,
  }) {
    return _then(
      _value.copyWith(
            ingredientName: null == ingredientName
                ? _value.ingredientName
                : ingredientName // ignore: cast_nullable_to_non_nullable
                      as String,
            pricePerUnit: null == pricePerUnit
                ? _value.pricePerUnit
                : pricePerUnit // ignore: cast_nullable_to_non_nullable
                      as double,
            unit: null == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as String,
            unitSize: null == unitSize
                ? _value.unitSize
                : unitSize // ignore: cast_nullable_to_non_nullable
                      as double,
            isUserDefined: null == isUserDefined
                ? _value.isUserDefined
                : isUserDefined // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IngredientPriceImplCopyWith<$Res>
    implements $IngredientPriceCopyWith<$Res> {
  factory _$$IngredientPriceImplCopyWith(
    _$IngredientPriceImpl value,
    $Res Function(_$IngredientPriceImpl) then,
  ) = __$$IngredientPriceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String ingredientName,
    double pricePerUnit,
    String unit,
    double unitSize,
    bool isUserDefined,
  });
}

/// @nodoc
class __$$IngredientPriceImplCopyWithImpl<$Res>
    extends _$IngredientPriceCopyWithImpl<$Res, _$IngredientPriceImpl>
    implements _$$IngredientPriceImplCopyWith<$Res> {
  __$$IngredientPriceImplCopyWithImpl(
    _$IngredientPriceImpl _value,
    $Res Function(_$IngredientPriceImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IngredientPrice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ingredientName = null,
    Object? pricePerUnit = null,
    Object? unit = null,
    Object? unitSize = null,
    Object? isUserDefined = null,
  }) {
    return _then(
      _$IngredientPriceImpl(
        ingredientName: null == ingredientName
            ? _value.ingredientName
            : ingredientName // ignore: cast_nullable_to_non_nullable
                  as String,
        pricePerUnit: null == pricePerUnit
            ? _value.pricePerUnit
            : pricePerUnit // ignore: cast_nullable_to_non_nullable
                  as double,
        unit: null == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as String,
        unitSize: null == unitSize
            ? _value.unitSize
            : unitSize // ignore: cast_nullable_to_non_nullable
                  as double,
        isUserDefined: null == isUserDefined
            ? _value.isUserDefined
            : isUserDefined // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$IngredientPriceImpl implements _IngredientPrice {
  const _$IngredientPriceImpl({
    required this.ingredientName,
    required this.pricePerUnit,
    required this.unit,
    required this.unitSize,
    this.isUserDefined = false,
  });

  @override
  final String ingredientName;
  @override
  final double pricePerUnit;
  @override
  final String unit;
  @override
  final double unitSize;
  @override
  @JsonKey()
  final bool isUserDefined;

  @override
  String toString() {
    return 'IngredientPrice(ingredientName: $ingredientName, pricePerUnit: $pricePerUnit, unit: $unit, unitSize: $unitSize, isUserDefined: $isUserDefined)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IngredientPriceImpl &&
            (identical(other.ingredientName, ingredientName) ||
                other.ingredientName == ingredientName) &&
            (identical(other.pricePerUnit, pricePerUnit) ||
                other.pricePerUnit == pricePerUnit) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.unitSize, unitSize) ||
                other.unitSize == unitSize) &&
            (identical(other.isUserDefined, isUserDefined) ||
                other.isUserDefined == isUserDefined));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    ingredientName,
    pricePerUnit,
    unit,
    unitSize,
    isUserDefined,
  );

  /// Create a copy of IngredientPrice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IngredientPriceImplCopyWith<_$IngredientPriceImpl> get copyWith =>
      __$$IngredientPriceImplCopyWithImpl<_$IngredientPriceImpl>(
        this,
        _$identity,
      );
}

abstract class _IngredientPrice implements IngredientPrice {
  const factory _IngredientPrice({
    required final String ingredientName,
    required final double pricePerUnit,
    required final String unit,
    required final double unitSize,
    final bool isUserDefined,
  }) = _$IngredientPriceImpl;

  @override
  String get ingredientName;
  @override
  double get pricePerUnit;
  @override
  String get unit;
  @override
  double get unitSize;
  @override
  bool get isUserDefined;

  /// Create a copy of IngredientPrice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IngredientPriceImplCopyWith<_$IngredientPriceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$IngredientCostItem {
  String get ingredientName => throw _privateConstructorUsedError;
  double get requiredQuantity => throw _privateConstructorUsedError;
  String get unit => throw _privateConstructorUsedError;
  double get unitCost => throw _privateConstructorUsedError;

  /// True when no price data was found and a fallback estimate was used.
  bool get isEstimated => throw _privateConstructorUsedError;

  /// Create a copy of IngredientCostItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IngredientCostItemCopyWith<IngredientCostItem> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IngredientCostItemCopyWith<$Res> {
  factory $IngredientCostItemCopyWith(
    IngredientCostItem value,
    $Res Function(IngredientCostItem) then,
  ) = _$IngredientCostItemCopyWithImpl<$Res, IngredientCostItem>;
  @useResult
  $Res call({
    String ingredientName,
    double requiredQuantity,
    String unit,
    double unitCost,
    bool isEstimated,
  });
}

/// @nodoc
class _$IngredientCostItemCopyWithImpl<$Res, $Val extends IngredientCostItem>
    implements $IngredientCostItemCopyWith<$Res> {
  _$IngredientCostItemCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IngredientCostItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ingredientName = null,
    Object? requiredQuantity = null,
    Object? unit = null,
    Object? unitCost = null,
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
            unitCost: null == unitCost
                ? _value.unitCost
                : unitCost // ignore: cast_nullable_to_non_nullable
                      as double,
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
abstract class _$$IngredientCostItemImplCopyWith<$Res>
    implements $IngredientCostItemCopyWith<$Res> {
  factory _$$IngredientCostItemImplCopyWith(
    _$IngredientCostItemImpl value,
    $Res Function(_$IngredientCostItemImpl) then,
  ) = __$$IngredientCostItemImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String ingredientName,
    double requiredQuantity,
    String unit,
    double unitCost,
    bool isEstimated,
  });
}

/// @nodoc
class __$$IngredientCostItemImplCopyWithImpl<$Res>
    extends _$IngredientCostItemCopyWithImpl<$Res, _$IngredientCostItemImpl>
    implements _$$IngredientCostItemImplCopyWith<$Res> {
  __$$IngredientCostItemImplCopyWithImpl(
    _$IngredientCostItemImpl _value,
    $Res Function(_$IngredientCostItemImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IngredientCostItem
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ingredientName = null,
    Object? requiredQuantity = null,
    Object? unit = null,
    Object? unitCost = null,
    Object? isEstimated = null,
  }) {
    return _then(
      _$IngredientCostItemImpl(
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
        unitCost: null == unitCost
            ? _value.unitCost
            : unitCost // ignore: cast_nullable_to_non_nullable
                  as double,
        isEstimated: null == isEstimated
            ? _value.isEstimated
            : isEstimated // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$IngredientCostItemImpl implements _IngredientCostItem {
  const _$IngredientCostItemImpl({
    required this.ingredientName,
    required this.requiredQuantity,
    required this.unit,
    required this.unitCost,
    this.isEstimated = false,
  });

  @override
  final String ingredientName;
  @override
  final double requiredQuantity;
  @override
  final String unit;
  @override
  final double unitCost;

  /// True when no price data was found and a fallback estimate was used.
  @override
  @JsonKey()
  final bool isEstimated;

  @override
  String toString() {
    return 'IngredientCostItem(ingredientName: $ingredientName, requiredQuantity: $requiredQuantity, unit: $unit, unitCost: $unitCost, isEstimated: $isEstimated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IngredientCostItemImpl &&
            (identical(other.ingredientName, ingredientName) ||
                other.ingredientName == ingredientName) &&
            (identical(other.requiredQuantity, requiredQuantity) ||
                other.requiredQuantity == requiredQuantity) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.isEstimated, isEstimated) ||
                other.isEstimated == isEstimated));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    ingredientName,
    requiredQuantity,
    unit,
    unitCost,
    isEstimated,
  );

  /// Create a copy of IngredientCostItem
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IngredientCostItemImplCopyWith<_$IngredientCostItemImpl> get copyWith =>
      __$$IngredientCostItemImplCopyWithImpl<_$IngredientCostItemImpl>(
        this,
        _$identity,
      );
}

abstract class _IngredientCostItem implements IngredientCostItem {
  const factory _IngredientCostItem({
    required final String ingredientName,
    required final double requiredQuantity,
    required final String unit,
    required final double unitCost,
    final bool isEstimated,
  }) = _$IngredientCostItemImpl;

  @override
  String get ingredientName;
  @override
  double get requiredQuantity;
  @override
  String get unit;
  @override
  double get unitCost;

  /// True when no price data was found and a fallback estimate was used.
  @override
  bool get isEstimated;

  /// Create a copy of IngredientCostItem
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IngredientCostItemImplCopyWith<_$IngredientCostItemImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$RecipeCost {
  String get recipeId => throw _privateConstructorUsedError;
  String get recipeName => throw _privateConstructorUsedError;
  double get totalCost => throw _privateConstructorUsedError;
  List<IngredientCostItem> get items => throw _privateConstructorUsedError;

  /// True when at least one item used an estimated price.
  bool get hasEstimated => throw _privateConstructorUsedError;

  /// Create a copy of RecipeCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecipeCostCopyWith<RecipeCost> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecipeCostCopyWith<$Res> {
  factory $RecipeCostCopyWith(
    RecipeCost value,
    $Res Function(RecipeCost) then,
  ) = _$RecipeCostCopyWithImpl<$Res, RecipeCost>;
  @useResult
  $Res call({
    String recipeId,
    String recipeName,
    double totalCost,
    List<IngredientCostItem> items,
    bool hasEstimated,
  });
}

/// @nodoc
class _$RecipeCostCopyWithImpl<$Res, $Val extends RecipeCost>
    implements $RecipeCostCopyWith<$Res> {
  _$RecipeCostCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RecipeCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recipeId = null,
    Object? recipeName = null,
    Object? totalCost = null,
    Object? items = null,
    Object? hasEstimated = null,
  }) {
    return _then(
      _value.copyWith(
            recipeId: null == recipeId
                ? _value.recipeId
                : recipeId // ignore: cast_nullable_to_non_nullable
                      as String,
            recipeName: null == recipeName
                ? _value.recipeName
                : recipeName // ignore: cast_nullable_to_non_nullable
                      as String,
            totalCost: null == totalCost
                ? _value.totalCost
                : totalCost // ignore: cast_nullable_to_non_nullable
                      as double,
            items: null == items
                ? _value.items
                : items // ignore: cast_nullable_to_non_nullable
                      as List<IngredientCostItem>,
            hasEstimated: null == hasEstimated
                ? _value.hasEstimated
                : hasEstimated // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RecipeCostImplCopyWith<$Res>
    implements $RecipeCostCopyWith<$Res> {
  factory _$$RecipeCostImplCopyWith(
    _$RecipeCostImpl value,
    $Res Function(_$RecipeCostImpl) then,
  ) = __$$RecipeCostImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String recipeId,
    String recipeName,
    double totalCost,
    List<IngredientCostItem> items,
    bool hasEstimated,
  });
}

/// @nodoc
class __$$RecipeCostImplCopyWithImpl<$Res>
    extends _$RecipeCostCopyWithImpl<$Res, _$RecipeCostImpl>
    implements _$$RecipeCostImplCopyWith<$Res> {
  __$$RecipeCostImplCopyWithImpl(
    _$RecipeCostImpl _value,
    $Res Function(_$RecipeCostImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RecipeCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? recipeId = null,
    Object? recipeName = null,
    Object? totalCost = null,
    Object? items = null,
    Object? hasEstimated = null,
  }) {
    return _then(
      _$RecipeCostImpl(
        recipeId: null == recipeId
            ? _value.recipeId
            : recipeId // ignore: cast_nullable_to_non_nullable
                  as String,
        recipeName: null == recipeName
            ? _value.recipeName
            : recipeName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalCost: null == totalCost
            ? _value.totalCost
            : totalCost // ignore: cast_nullable_to_non_nullable
                  as double,
        items: null == items
            ? _value._items
            : items // ignore: cast_nullable_to_non_nullable
                  as List<IngredientCostItem>,
        hasEstimated: null == hasEstimated
            ? _value.hasEstimated
            : hasEstimated // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$RecipeCostImpl implements _RecipeCost {
  const _$RecipeCostImpl({
    required this.recipeId,
    required this.recipeName,
    required this.totalCost,
    required final List<IngredientCostItem> items,
    this.hasEstimated = false,
  }) : _items = items;

  @override
  final String recipeId;
  @override
  final String recipeName;
  @override
  final double totalCost;
  final List<IngredientCostItem> _items;
  @override
  List<IngredientCostItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// True when at least one item used an estimated price.
  @override
  @JsonKey()
  final bool hasEstimated;

  @override
  String toString() {
    return 'RecipeCost(recipeId: $recipeId, recipeName: $recipeName, totalCost: $totalCost, items: $items, hasEstimated: $hasEstimated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecipeCostImpl &&
            (identical(other.recipeId, recipeId) ||
                other.recipeId == recipeId) &&
            (identical(other.recipeName, recipeName) ||
                other.recipeName == recipeName) &&
            (identical(other.totalCost, totalCost) ||
                other.totalCost == totalCost) &&
            const DeepCollectionEquality().equals(other._items, _items) &&
            (identical(other.hasEstimated, hasEstimated) ||
                other.hasEstimated == hasEstimated));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    recipeId,
    recipeName,
    totalCost,
    const DeepCollectionEquality().hash(_items),
    hasEstimated,
  );

  /// Create a copy of RecipeCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecipeCostImplCopyWith<_$RecipeCostImpl> get copyWith =>
      __$$RecipeCostImplCopyWithImpl<_$RecipeCostImpl>(this, _$identity);
}

abstract class _RecipeCost implements RecipeCost {
  const factory _RecipeCost({
    required final String recipeId,
    required final String recipeName,
    required final double totalCost,
    required final List<IngredientCostItem> items,
    final bool hasEstimated,
  }) = _$RecipeCostImpl;

  @override
  String get recipeId;
  @override
  String get recipeName;
  @override
  double get totalCost;
  @override
  List<IngredientCostItem> get items;

  /// True when at least one item used an estimated price.
  @override
  bool get hasEstimated;

  /// Create a copy of RecipeCost
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecipeCostImplCopyWith<_$RecipeCostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$DailyMealCost {
  DateTime get date => throw _privateConstructorUsedError;
  String get mealType => throw _privateConstructorUsedError;
  List<RecipeCost> get entries => throw _privateConstructorUsedError;
  double get mealTotalCost => throw _privateConstructorUsedError;

  /// Create a copy of DailyMealCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyMealCostCopyWith<DailyMealCost> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyMealCostCopyWith<$Res> {
  factory $DailyMealCostCopyWith(
    DailyMealCost value,
    $Res Function(DailyMealCost) then,
  ) = _$DailyMealCostCopyWithImpl<$Res, DailyMealCost>;
  @useResult
  $Res call({
    DateTime date,
    String mealType,
    List<RecipeCost> entries,
    double mealTotalCost,
  });
}

/// @nodoc
class _$DailyMealCostCopyWithImpl<$Res, $Val extends DailyMealCost>
    implements $DailyMealCostCopyWith<$Res> {
  _$DailyMealCostCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyMealCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? mealType = null,
    Object? entries = null,
    Object? mealTotalCost = null,
  }) {
    return _then(
      _value.copyWith(
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            mealType: null == mealType
                ? _value.mealType
                : mealType // ignore: cast_nullable_to_non_nullable
                      as String,
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<RecipeCost>,
            mealTotalCost: null == mealTotalCost
                ? _value.mealTotalCost
                : mealTotalCost // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DailyMealCostImplCopyWith<$Res>
    implements $DailyMealCostCopyWith<$Res> {
  factory _$$DailyMealCostImplCopyWith(
    _$DailyMealCostImpl value,
    $Res Function(_$DailyMealCostImpl) then,
  ) = __$$DailyMealCostImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    DateTime date,
    String mealType,
    List<RecipeCost> entries,
    double mealTotalCost,
  });
}

/// @nodoc
class __$$DailyMealCostImplCopyWithImpl<$Res>
    extends _$DailyMealCostCopyWithImpl<$Res, _$DailyMealCostImpl>
    implements _$$DailyMealCostImplCopyWith<$Res> {
  __$$DailyMealCostImplCopyWithImpl(
    _$DailyMealCostImpl _value,
    $Res Function(_$DailyMealCostImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DailyMealCost
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? mealType = null,
    Object? entries = null,
    Object? mealTotalCost = null,
  }) {
    return _then(
      _$DailyMealCostImpl(
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        mealType: null == mealType
            ? _value.mealType
            : mealType // ignore: cast_nullable_to_non_nullable
                  as String,
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<RecipeCost>,
        mealTotalCost: null == mealTotalCost
            ? _value.mealTotalCost
            : mealTotalCost // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc

class _$DailyMealCostImpl implements _DailyMealCost {
  const _$DailyMealCostImpl({
    required this.date,
    required this.mealType,
    required final List<RecipeCost> entries,
    required this.mealTotalCost,
  }) : _entries = entries;

  @override
  final DateTime date;
  @override
  final String mealType;
  final List<RecipeCost> _entries;
  @override
  List<RecipeCost> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  final double mealTotalCost;

  @override
  String toString() {
    return 'DailyMealCost(date: $date, mealType: $mealType, entries: $entries, mealTotalCost: $mealTotalCost)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyMealCostImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.mealType, mealType) ||
                other.mealType == mealType) &&
            const DeepCollectionEquality().equals(other._entries, _entries) &&
            (identical(other.mealTotalCost, mealTotalCost) ||
                other.mealTotalCost == mealTotalCost));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    date,
    mealType,
    const DeepCollectionEquality().hash(_entries),
    mealTotalCost,
  );

  /// Create a copy of DailyMealCost
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyMealCostImplCopyWith<_$DailyMealCostImpl> get copyWith =>
      __$$DailyMealCostImplCopyWithImpl<_$DailyMealCostImpl>(this, _$identity);
}

abstract class _DailyMealCost implements DailyMealCost {
  const factory _DailyMealCost({
    required final DateTime date,
    required final String mealType,
    required final List<RecipeCost> entries,
    required final double mealTotalCost,
  }) = _$DailyMealCostImpl;

  @override
  DateTime get date;
  @override
  String get mealType;
  @override
  List<RecipeCost> get entries;
  @override
  double get mealTotalCost;

  /// Create a copy of DailyMealCost
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyMealCostImplCopyWith<_$DailyMealCostImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
