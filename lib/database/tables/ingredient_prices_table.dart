import 'package:drift/drift.dart';

/// Stores user-defined ingredient price overrides.
///
/// Rows in this table override the builtin hardcoded prices in
/// [BuiltinPriceRepositoryImpl]. Ingredients not present here fall back
/// to the hardcoded defaults.
class IngredientPricesTable extends Table {
  @override
  String get tableName => 'ingredient_prices';

  /// Korean normalized ingredient name — serves as the primary key.
  TextColumn get ingredientName => text()();

  /// Price per [unitSize] units (Korean Won).
  RealColumn get pricePerUnit => real()();

  /// Unit of measurement: 'g', 'ml', or '개'.
  TextColumn get unit => text()();

  /// The quantity that [pricePerUnit] covers (e.g. 100 means per 100 g).
  RealColumn get unitSize => real()();

  /// True when this row was created or modified by the user.
  BoolColumn get isUserDefined =>
      boolean().withDefault(const Constant(false))();

  /// Last modification timestamp in milliseconds since epoch.
  IntColumn get updatedAt => integer()();

  @override
  Set<Column> get primaryKey => {ingredientName};
}
