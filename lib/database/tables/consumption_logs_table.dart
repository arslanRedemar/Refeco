import 'package:drift/drift.dart';

/// Stores a snapshot of actual food/meal consumption for a given date and meal type.
///
/// Nutrition values are denormalized at insert time from the recipe's NutritionInfo,
/// multiplied by [servings], so historical records remain stable even if the recipe
/// is later edited or deleted.
class ConsumptionLogsTable extends Table {
  @override
  String get tableName => 'consumption_logs';

  /// UUID primary key.
  TextColumn get id => text()();

  /// The date of consumption (stored as midnight DateTime for the day).
  DateTimeColumn get date => dateTime()();

  /// Meal type: breakfast / lunch / dinner / snack.
  TextColumn get mealType => text()();

  /// Optional reference to the source recipe. Null when manually entered without recipe.
  TextColumn get recipeId => text().nullable()();

  /// Display name of the food (snapshot — not a live FK to recipe).
  TextColumn get recipeName => text()();

  /// Number of servings consumed.
  RealColumn get servings => real().withDefault(const Constant(1.0))();

  /// Optional reference to the meal plan entry that triggered this log.
  TextColumn get mealPlanEntryId => text().nullable()();

  // --- Nutrition snapshot (per [servings]) ---

  RealColumn get calories => real().withDefault(const Constant(0.0))();
  RealColumn get carbohydrates => real().withDefault(const Constant(0.0))();
  RealColumn get protein => real().withDefault(const Constant(0.0))();
  RealColumn get fat => real().withDefault(const Constant(0.0))();
  RealColumn get fiber => real().withDefault(const Constant(0.0))();
  RealColumn get sugar => real().withDefault(const Constant(0.0))();
  RealColumn get saturatedFat => real().withDefault(const Constant(0.0))();
  RealColumn get sodium => real().withDefault(const Constant(0.0))();
  RealColumn get potassium => real().withDefault(const Constant(0.0))();
  RealColumn get calcium => real().withDefault(const Constant(0.0))();
  RealColumn get iron => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminC => real().withDefault(const Constant(0.0))();
  RealColumn get cholesterol => real().withDefault(const Constant(0.0))();
  RealColumn get transFat => real().withDefault(const Constant(0.0))();
  RealColumn get zinc => real().withDefault(const Constant(0.0))();
  RealColumn get phosphorus => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminA => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminD => real().withDefault(const Constant(0.0))();
  RealColumn get folate => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminB12 => real().withDefault(const Constant(0.0))();

  /// Wall-clock time when this log was created.
  DateTimeColumn get loggedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
