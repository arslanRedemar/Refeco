// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recipe.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Recipe {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  List<String> get mealTypes => throw _privateConstructorUsedError;
  int get servings => throw _privateConstructorUsedError;
  int get cookingTimeMinutes => throw _privateConstructorUsedError;
  String get instructions => throw _privateConstructorUsedError;
  List<String> get tags => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  bool get isUserCreated => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  List<RecipeIngredient> get ingredients => throw _privateConstructorUsedError;
  NutritionInfo? get nutritionInfo => throw _privateConstructorUsedError;

  /// Create a copy of Recipe
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RecipeCopyWith<Recipe> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RecipeCopyWith<$Res> {
  factory $RecipeCopyWith(Recipe value, $Res Function(Recipe) then) =
      _$RecipeCopyWithImpl<$Res, Recipe>;
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    String category,
    List<String> mealTypes,
    int servings,
    int cookingTimeMinutes,
    String instructions,
    List<String> tags,
    String? imageUrl,
    bool isUserCreated,
    DateTime createdAt,
    List<RecipeIngredient> ingredients,
    NutritionInfo? nutritionInfo,
  });

  $NutritionInfoCopyWith<$Res>? get nutritionInfo;
}

/// @nodoc
class _$RecipeCopyWithImpl<$Res, $Val extends Recipe>
    implements $RecipeCopyWith<$Res> {
  _$RecipeCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Recipe
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? mealTypes = null,
    Object? servings = null,
    Object? cookingTimeMinutes = null,
    Object? instructions = null,
    Object? tags = null,
    Object? imageUrl = freezed,
    Object? isUserCreated = null,
    Object? createdAt = null,
    Object? ingredients = null,
    Object? nutritionInfo = freezed,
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
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            mealTypes: null == mealTypes
                ? _value.mealTypes
                : mealTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            servings: null == servings
                ? _value.servings
                : servings // ignore: cast_nullable_to_non_nullable
                      as int,
            cookingTimeMinutes: null == cookingTimeMinutes
                ? _value.cookingTimeMinutes
                : cookingTimeMinutes // ignore: cast_nullable_to_non_nullable
                      as int,
            instructions: null == instructions
                ? _value.instructions
                : instructions // ignore: cast_nullable_to_non_nullable
                      as String,
            tags: null == tags
                ? _value.tags
                : tags // ignore: cast_nullable_to_non_nullable
                      as List<String>,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            isUserCreated: null == isUserCreated
                ? _value.isUserCreated
                : isUserCreated // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            ingredients: null == ingredients
                ? _value.ingredients
                : ingredients // ignore: cast_nullable_to_non_nullable
                      as List<RecipeIngredient>,
            nutritionInfo: freezed == nutritionInfo
                ? _value.nutritionInfo
                : nutritionInfo // ignore: cast_nullable_to_non_nullable
                      as NutritionInfo?,
          )
          as $Val,
    );
  }

  /// Create a copy of Recipe
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NutritionInfoCopyWith<$Res>? get nutritionInfo {
    if (_value.nutritionInfo == null) {
      return null;
    }

    return $NutritionInfoCopyWith<$Res>(_value.nutritionInfo!, (value) {
      return _then(_value.copyWith(nutritionInfo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$RecipeImplCopyWith<$Res> implements $RecipeCopyWith<$Res> {
  factory _$$RecipeImplCopyWith(
    _$RecipeImpl value,
    $Res Function(_$RecipeImpl) then,
  ) = __$$RecipeImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String description,
    String category,
    List<String> mealTypes,
    int servings,
    int cookingTimeMinutes,
    String instructions,
    List<String> tags,
    String? imageUrl,
    bool isUserCreated,
    DateTime createdAt,
    List<RecipeIngredient> ingredients,
    NutritionInfo? nutritionInfo,
  });

  @override
  $NutritionInfoCopyWith<$Res>? get nutritionInfo;
}

/// @nodoc
class __$$RecipeImplCopyWithImpl<$Res>
    extends _$RecipeCopyWithImpl<$Res, _$RecipeImpl>
    implements _$$RecipeImplCopyWith<$Res> {
  __$$RecipeImplCopyWithImpl(
    _$RecipeImpl _value,
    $Res Function(_$RecipeImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Recipe
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? description = null,
    Object? category = null,
    Object? mealTypes = null,
    Object? servings = null,
    Object? cookingTimeMinutes = null,
    Object? instructions = null,
    Object? tags = null,
    Object? imageUrl = freezed,
    Object? isUserCreated = null,
    Object? createdAt = null,
    Object? ingredients = null,
    Object? nutritionInfo = freezed,
  }) {
    return _then(
      _$RecipeImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        mealTypes: null == mealTypes
            ? _value._mealTypes
            : mealTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        servings: null == servings
            ? _value.servings
            : servings // ignore: cast_nullable_to_non_nullable
                  as int,
        cookingTimeMinutes: null == cookingTimeMinutes
            ? _value.cookingTimeMinutes
            : cookingTimeMinutes // ignore: cast_nullable_to_non_nullable
                  as int,
        instructions: null == instructions
            ? _value.instructions
            : instructions // ignore: cast_nullable_to_non_nullable
                  as String,
        tags: null == tags
            ? _value._tags
            : tags // ignore: cast_nullable_to_non_nullable
                  as List<String>,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        isUserCreated: null == isUserCreated
            ? _value.isUserCreated
            : isUserCreated // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        ingredients: null == ingredients
            ? _value._ingredients
            : ingredients // ignore: cast_nullable_to_non_nullable
                  as List<RecipeIngredient>,
        nutritionInfo: freezed == nutritionInfo
            ? _value.nutritionInfo
            : nutritionInfo // ignore: cast_nullable_to_non_nullable
                  as NutritionInfo?,
      ),
    );
  }
}

/// @nodoc

class _$RecipeImpl extends _Recipe {
  const _$RecipeImpl({
    required this.id,
    required this.name,
    this.description = '',
    required this.category,
    final List<String> mealTypes = const ['breakfast', 'lunch', 'dinner'],
    this.servings = 2,
    this.cookingTimeMinutes = 30,
    this.instructions = '',
    final List<String> tags = const [],
    this.imageUrl,
    this.isUserCreated = false,
    required this.createdAt,
    final List<RecipeIngredient> ingredients = const [],
    this.nutritionInfo,
  }) : _mealTypes = mealTypes,
       _tags = tags,
       _ingredients = ingredients,
       super._();

  @override
  final String id;
  @override
  final String name;
  @override
  @JsonKey()
  final String description;
  @override
  final String category;
  final List<String> _mealTypes;
  @override
  @JsonKey()
  List<String> get mealTypes {
    if (_mealTypes is EqualUnmodifiableListView) return _mealTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_mealTypes);
  }

  @override
  @JsonKey()
  final int servings;
  @override
  @JsonKey()
  final int cookingTimeMinutes;
  @override
  @JsonKey()
  final String instructions;
  final List<String> _tags;
  @override
  @JsonKey()
  List<String> get tags {
    if (_tags is EqualUnmodifiableListView) return _tags;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tags);
  }

  @override
  final String? imageUrl;
  @override
  @JsonKey()
  final bool isUserCreated;
  @override
  final DateTime createdAt;
  final List<RecipeIngredient> _ingredients;
  @override
  @JsonKey()
  List<RecipeIngredient> get ingredients {
    if (_ingredients is EqualUnmodifiableListView) return _ingredients;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_ingredients);
  }

  @override
  final NutritionInfo? nutritionInfo;

  @override
  String toString() {
    return 'Recipe(id: $id, name: $name, description: $description, category: $category, mealTypes: $mealTypes, servings: $servings, cookingTimeMinutes: $cookingTimeMinutes, instructions: $instructions, tags: $tags, imageUrl: $imageUrl, isUserCreated: $isUserCreated, createdAt: $createdAt, ingredients: $ingredients, nutritionInfo: $nutritionInfo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RecipeImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            const DeepCollectionEquality().equals(
              other._mealTypes,
              _mealTypes,
            ) &&
            (identical(other.servings, servings) ||
                other.servings == servings) &&
            (identical(other.cookingTimeMinutes, cookingTimeMinutes) ||
                other.cookingTimeMinutes == cookingTimeMinutes) &&
            (identical(other.instructions, instructions) ||
                other.instructions == instructions) &&
            const DeepCollectionEquality().equals(other._tags, _tags) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            (identical(other.isUserCreated, isUserCreated) ||
                other.isUserCreated == isUserCreated) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(
              other._ingredients,
              _ingredients,
            ) &&
            (identical(other.nutritionInfo, nutritionInfo) ||
                other.nutritionInfo == nutritionInfo));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    description,
    category,
    const DeepCollectionEquality().hash(_mealTypes),
    servings,
    cookingTimeMinutes,
    instructions,
    const DeepCollectionEquality().hash(_tags),
    imageUrl,
    isUserCreated,
    createdAt,
    const DeepCollectionEquality().hash(_ingredients),
    nutritionInfo,
  );

  /// Create a copy of Recipe
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RecipeImplCopyWith<_$RecipeImpl> get copyWith =>
      __$$RecipeImplCopyWithImpl<_$RecipeImpl>(this, _$identity);
}

abstract class _Recipe extends Recipe {
  const factory _Recipe({
    required final String id,
    required final String name,
    final String description,
    required final String category,
    final List<String> mealTypes,
    final int servings,
    final int cookingTimeMinutes,
    final String instructions,
    final List<String> tags,
    final String? imageUrl,
    final bool isUserCreated,
    required final DateTime createdAt,
    final List<RecipeIngredient> ingredients,
    final NutritionInfo? nutritionInfo,
  }) = _$RecipeImpl;
  const _Recipe._() : super._();

  @override
  String get id;
  @override
  String get name;
  @override
  String get description;
  @override
  String get category;
  @override
  List<String> get mealTypes;
  @override
  int get servings;
  @override
  int get cookingTimeMinutes;
  @override
  String get instructions;
  @override
  List<String> get tags;
  @override
  String? get imageUrl;
  @override
  bool get isUserCreated;
  @override
  DateTime get createdAt;
  @override
  List<RecipeIngredient> get ingredients;
  @override
  NutritionInfo? get nutritionInfo;

  /// Create a copy of Recipe
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RecipeImplCopyWith<_$RecipeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
