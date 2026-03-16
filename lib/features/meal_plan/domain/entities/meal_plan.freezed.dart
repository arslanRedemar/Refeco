// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meal_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$MealPlan {
  String get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  bool get isActive => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  List<MealPlanEntry> get entries => throw _privateConstructorUsedError;

  /// Create a copy of MealPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealPlanCopyWith<MealPlan> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealPlanCopyWith<$Res> {
  factory $MealPlanCopyWith(MealPlan value, $Res Function(MealPlan) then) =
      _$MealPlanCopyWithImpl<$Res, MealPlan>;
  @useResult
  $Res call({
    String id,
    String name,
    DateTime startDate,
    DateTime endDate,
    String? notes,
    bool isActive,
    DateTime createdAt,
    List<MealPlanEntry> entries,
  });
}

/// @nodoc
class _$MealPlanCopyWithImpl<$Res, $Val extends MealPlan>
    implements $MealPlanCopyWith<$Res> {
  _$MealPlanCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? notes = freezed,
    Object? isActive = null,
    Object? createdAt = null,
    Object? entries = null,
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
            startDate: null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            endDate: null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            isActive: null == isActive
                ? _value.isActive
                : isActive // ignore: cast_nullable_to_non_nullable
                      as bool,
            createdAt: null == createdAt
                ? _value.createdAt
                : createdAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            entries: null == entries
                ? _value.entries
                : entries // ignore: cast_nullable_to_non_nullable
                      as List<MealPlanEntry>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MealPlanImplCopyWith<$Res>
    implements $MealPlanCopyWith<$Res> {
  factory _$$MealPlanImplCopyWith(
    _$MealPlanImpl value,
    $Res Function(_$MealPlanImpl) then,
  ) = __$$MealPlanImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    DateTime startDate,
    DateTime endDate,
    String? notes,
    bool isActive,
    DateTime createdAt,
    List<MealPlanEntry> entries,
  });
}

/// @nodoc
class __$$MealPlanImplCopyWithImpl<$Res>
    extends _$MealPlanCopyWithImpl<$Res, _$MealPlanImpl>
    implements _$$MealPlanImplCopyWith<$Res> {
  __$$MealPlanImplCopyWithImpl(
    _$MealPlanImpl _value,
    $Res Function(_$MealPlanImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MealPlan
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? notes = freezed,
    Object? isActive = null,
    Object? createdAt = null,
    Object? entries = null,
  }) {
    return _then(
      _$MealPlanImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        startDate: null == startDate
            ? _value.startDate
            : startDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        endDate: null == endDate
            ? _value.endDate
            : endDate // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        isActive: null == isActive
            ? _value.isActive
            : isActive // ignore: cast_nullable_to_non_nullable
                  as bool,
        createdAt: null == createdAt
            ? _value.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        entries: null == entries
            ? _value._entries
            : entries // ignore: cast_nullable_to_non_nullable
                  as List<MealPlanEntry>,
      ),
    );
  }
}

/// @nodoc

class _$MealPlanImpl extends _MealPlan {
  const _$MealPlanImpl({
    required this.id,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.notes,
    this.isActive = true,
    required this.createdAt,
    final List<MealPlanEntry> entries = const [],
  }) : _entries = entries,
       super._();

  @override
  final String id;
  @override
  final String name;
  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final String? notes;
  @override
  @JsonKey()
  final bool isActive;
  @override
  final DateTime createdAt;
  final List<MealPlanEntry> _entries;
  @override
  @JsonKey()
  List<MealPlanEntry> get entries {
    if (_entries is EqualUnmodifiableListView) return _entries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_entries);
  }

  @override
  String toString() {
    return 'MealPlan(id: $id, name: $name, startDate: $startDate, endDate: $endDate, notes: $notes, isActive: $isActive, createdAt: $createdAt, entries: $entries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealPlanImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.isActive, isActive) ||
                other.isActive == isActive) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._entries, _entries));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    startDate,
    endDate,
    notes,
    isActive,
    createdAt,
    const DeepCollectionEquality().hash(_entries),
  );

  /// Create a copy of MealPlan
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealPlanImplCopyWith<_$MealPlanImpl> get copyWith =>
      __$$MealPlanImplCopyWithImpl<_$MealPlanImpl>(this, _$identity);
}

abstract class _MealPlan extends MealPlan {
  const factory _MealPlan({
    required final String id,
    required final String name,
    required final DateTime startDate,
    required final DateTime endDate,
    final String? notes,
    final bool isActive,
    required final DateTime createdAt,
    final List<MealPlanEntry> entries,
  }) = _$MealPlanImpl;
  const _MealPlan._() : super._();

  @override
  String get id;
  @override
  String get name;
  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  String? get notes;
  @override
  bool get isActive;
  @override
  DateTime get createdAt;
  @override
  List<MealPlanEntry> get entries;

  /// Create a copy of MealPlan
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealPlanImplCopyWith<_$MealPlanImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$MealPlanEntry {
  String get id => throw _privateConstructorUsedError;
  String get mealPlanId => throw _privateConstructorUsedError;
  String get recipeId => throw _privateConstructorUsedError;
  DateTime get date => throw _privateConstructorUsedError;
  String get mealType => throw _privateConstructorUsedError;
  double get servings => throw _privateConstructorUsedError;
  String? get notes =>
      throw _privateConstructorUsedError; // 조인된 레시피 또는 남은음식 이름 캐시
  String? get recipeName => throw _privateConstructorUsedError;
  double? get recipeCalories =>
      throw _privateConstructorUsedError; // 끼니 내 역할: 'main', 'side', 'dessert'. null은 주요리로 취급.
  String? get dishRole =>
      throw _privateConstructorUsedError; // 남은음식·반찬 항목 ID (nullable). 설정 시 레시피가 아닌 남은음식 entry.
  String? get leftoverItemId => throw _privateConstructorUsedError;

  /// Create a copy of MealPlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MealPlanEntryCopyWith<MealPlanEntry> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MealPlanEntryCopyWith<$Res> {
  factory $MealPlanEntryCopyWith(
    MealPlanEntry value,
    $Res Function(MealPlanEntry) then,
  ) = _$MealPlanEntryCopyWithImpl<$Res, MealPlanEntry>;
  @useResult
  $Res call({
    String id,
    String mealPlanId,
    String recipeId,
    DateTime date,
    String mealType,
    double servings,
    String? notes,
    String? recipeName,
    double? recipeCalories,
    String? dishRole,
    String? leftoverItemId,
  });
}

/// @nodoc
class _$MealPlanEntryCopyWithImpl<$Res, $Val extends MealPlanEntry>
    implements $MealPlanEntryCopyWith<$Res> {
  _$MealPlanEntryCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MealPlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mealPlanId = null,
    Object? recipeId = null,
    Object? date = null,
    Object? mealType = null,
    Object? servings = null,
    Object? notes = freezed,
    Object? recipeName = freezed,
    Object? recipeCalories = freezed,
    Object? dishRole = freezed,
    Object? leftoverItemId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            mealPlanId: null == mealPlanId
                ? _value.mealPlanId
                : mealPlanId // ignore: cast_nullable_to_non_nullable
                      as String,
            recipeId: null == recipeId
                ? _value.recipeId
                : recipeId // ignore: cast_nullable_to_non_nullable
                      as String,
            date: null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                      as DateTime,
            mealType: null == mealType
                ? _value.mealType
                : mealType // ignore: cast_nullable_to_non_nullable
                      as String,
            servings: null == servings
                ? _value.servings
                : servings // ignore: cast_nullable_to_non_nullable
                      as double,
            notes: freezed == notes
                ? _value.notes
                : notes // ignore: cast_nullable_to_non_nullable
                      as String?,
            recipeName: freezed == recipeName
                ? _value.recipeName
                : recipeName // ignore: cast_nullable_to_non_nullable
                      as String?,
            recipeCalories: freezed == recipeCalories
                ? _value.recipeCalories
                : recipeCalories // ignore: cast_nullable_to_non_nullable
                      as double?,
            dishRole: freezed == dishRole
                ? _value.dishRole
                : dishRole // ignore: cast_nullable_to_non_nullable
                      as String?,
            leftoverItemId: freezed == leftoverItemId
                ? _value.leftoverItemId
                : leftoverItemId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MealPlanEntryImplCopyWith<$Res>
    implements $MealPlanEntryCopyWith<$Res> {
  factory _$$MealPlanEntryImplCopyWith(
    _$MealPlanEntryImpl value,
    $Res Function(_$MealPlanEntryImpl) then,
  ) = __$$MealPlanEntryImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String mealPlanId,
    String recipeId,
    DateTime date,
    String mealType,
    double servings,
    String? notes,
    String? recipeName,
    double? recipeCalories,
    String? dishRole,
    String? leftoverItemId,
  });
}

/// @nodoc
class __$$MealPlanEntryImplCopyWithImpl<$Res>
    extends _$MealPlanEntryCopyWithImpl<$Res, _$MealPlanEntryImpl>
    implements _$$MealPlanEntryImplCopyWith<$Res> {
  __$$MealPlanEntryImplCopyWithImpl(
    _$MealPlanEntryImpl _value,
    $Res Function(_$MealPlanEntryImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MealPlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? mealPlanId = null,
    Object? recipeId = null,
    Object? date = null,
    Object? mealType = null,
    Object? servings = null,
    Object? notes = freezed,
    Object? recipeName = freezed,
    Object? recipeCalories = freezed,
    Object? dishRole = freezed,
    Object? leftoverItemId = freezed,
  }) {
    return _then(
      _$MealPlanEntryImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        mealPlanId: null == mealPlanId
            ? _value.mealPlanId
            : mealPlanId // ignore: cast_nullable_to_non_nullable
                  as String,
        recipeId: null == recipeId
            ? _value.recipeId
            : recipeId // ignore: cast_nullable_to_non_nullable
                  as String,
        date: null == date
            ? _value.date
            : date // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        mealType: null == mealType
            ? _value.mealType
            : mealType // ignore: cast_nullable_to_non_nullable
                  as String,
        servings: null == servings
            ? _value.servings
            : servings // ignore: cast_nullable_to_non_nullable
                  as double,
        notes: freezed == notes
            ? _value.notes
            : notes // ignore: cast_nullable_to_non_nullable
                  as String?,
        recipeName: freezed == recipeName
            ? _value.recipeName
            : recipeName // ignore: cast_nullable_to_non_nullable
                  as String?,
        recipeCalories: freezed == recipeCalories
            ? _value.recipeCalories
            : recipeCalories // ignore: cast_nullable_to_non_nullable
                  as double?,
        dishRole: freezed == dishRole
            ? _value.dishRole
            : dishRole // ignore: cast_nullable_to_non_nullable
                  as String?,
        leftoverItemId: freezed == leftoverItemId
            ? _value.leftoverItemId
            : leftoverItemId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$MealPlanEntryImpl extends _MealPlanEntry {
  const _$MealPlanEntryImpl({
    required this.id,
    required this.mealPlanId,
    required this.recipeId,
    required this.date,
    required this.mealType,
    this.servings = 1.0,
    this.notes,
    this.recipeName,
    this.recipeCalories,
    this.dishRole,
    this.leftoverItemId,
  }) : super._();

  @override
  final String id;
  @override
  final String mealPlanId;
  @override
  final String recipeId;
  @override
  final DateTime date;
  @override
  final String mealType;
  @override
  @JsonKey()
  final double servings;
  @override
  final String? notes;
  // 조인된 레시피 또는 남은음식 이름 캐시
  @override
  final String? recipeName;
  @override
  final double? recipeCalories;
  // 끼니 내 역할: 'main', 'side', 'dessert'. null은 주요리로 취급.
  @override
  final String? dishRole;
  // 남은음식·반찬 항목 ID (nullable). 설정 시 레시피가 아닌 남은음식 entry.
  @override
  final String? leftoverItemId;

  @override
  String toString() {
    return 'MealPlanEntry(id: $id, mealPlanId: $mealPlanId, recipeId: $recipeId, date: $date, mealType: $mealType, servings: $servings, notes: $notes, recipeName: $recipeName, recipeCalories: $recipeCalories, dishRole: $dishRole, leftoverItemId: $leftoverItemId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MealPlanEntryImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.mealPlanId, mealPlanId) ||
                other.mealPlanId == mealPlanId) &&
            (identical(other.recipeId, recipeId) ||
                other.recipeId == recipeId) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.mealType, mealType) ||
                other.mealType == mealType) &&
            (identical(other.servings, servings) ||
                other.servings == servings) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.recipeName, recipeName) ||
                other.recipeName == recipeName) &&
            (identical(other.recipeCalories, recipeCalories) ||
                other.recipeCalories == recipeCalories) &&
            (identical(other.dishRole, dishRole) ||
                other.dishRole == dishRole) &&
            (identical(other.leftoverItemId, leftoverItemId) ||
                other.leftoverItemId == leftoverItemId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    mealPlanId,
    recipeId,
    date,
    mealType,
    servings,
    notes,
    recipeName,
    recipeCalories,
    dishRole,
    leftoverItemId,
  );

  /// Create a copy of MealPlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MealPlanEntryImplCopyWith<_$MealPlanEntryImpl> get copyWith =>
      __$$MealPlanEntryImplCopyWithImpl<_$MealPlanEntryImpl>(this, _$identity);
}

abstract class _MealPlanEntry extends MealPlanEntry {
  const factory _MealPlanEntry({
    required final String id,
    required final String mealPlanId,
    required final String recipeId,
    required final DateTime date,
    required final String mealType,
    final double servings,
    final String? notes,
    final String? recipeName,
    final double? recipeCalories,
    final String? dishRole,
    final String? leftoverItemId,
  }) = _$MealPlanEntryImpl;
  const _MealPlanEntry._() : super._();

  @override
  String get id;
  @override
  String get mealPlanId;
  @override
  String get recipeId;
  @override
  DateTime get date;
  @override
  String get mealType;
  @override
  double get servings;
  @override
  String? get notes; // 조인된 레시피 또는 남은음식 이름 캐시
  @override
  String? get recipeName;
  @override
  double? get recipeCalories; // 끼니 내 역할: 'main', 'side', 'dessert'. null은 주요리로 취급.
  @override
  String? get dishRole; // 남은음식·반찬 항목 ID (nullable). 설정 시 레시피가 아닌 남은음식 entry.
  @override
  String? get leftoverItemId;

  /// Create a copy of MealPlanEntry
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MealPlanEntryImplCopyWith<_$MealPlanEntryImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
