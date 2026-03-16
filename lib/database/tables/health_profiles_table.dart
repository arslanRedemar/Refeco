import 'package:drift/drift.dart';

class HealthProfilesTable extends Table {
  @override
  String get tableName => 'health_profiles';

  TextColumn get id => text()();
  TextColumn get name => text()();
  IntColumn get age => integer().withDefault(const Constant(30))();
  TextColumn get gender => text().withDefault(const Constant('unknown'))(); // male, female, unknown
  RealColumn get weightKg => real().nullable()();
  RealColumn get heightCm => real().nullable()();
  TextColumn get activityLevel =>
      text().withDefault(const Constant('moderate'))(); // sedentary, light, moderate, active, very_active
  TextColumn get healthConditions =>
      text().withDefault(const Constant('[]'))(); // JSON array
  TextColumn get dietaryPreferences =>
      text().withDefault(const Constant('[]'))(); // JSON array: vegetarian, vegan, gluten_free 등
  TextColumn get allergies =>
      text().withDefault(const Constant('[]'))(); // JSON array
  BoolColumn get isActive =>
      boolean().withDefault(const Constant(true))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
