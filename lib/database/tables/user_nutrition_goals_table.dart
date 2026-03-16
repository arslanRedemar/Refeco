import 'package:drift/drift.dart';

/// Drift table definition for user-overridden nutrition goals.
///
/// Each row stores a custom goal value for one nutrient key.
/// When [isEnabled] is true, this value overrides the profile-based automatic goal.
class UserNutritionGoalsTable extends Table {
  /// Nutrient key that acts as the primary key (e.g. 'calories', 'sodium').
  TextColumn get nutrientKey => text()();

  /// User-defined target value for the nutrient.
  RealColumn get customGoalValue => real()();

  /// Whether this override is currently active.
  /// When false, the automatic profile-based goal is used instead.
  BoolColumn get isEnabled =>
      boolean().withDefault(const Constant(true))();

  /// Timestamp of the last modification.
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {nutrientKey};
}
