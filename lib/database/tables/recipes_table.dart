import 'package:drift/drift.dart';

class RecipesTable extends Table {
  @override
  String get tableName => 'recipes';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get category => text()(); // 한식, 양식, 중식, 일식, 기타
  TextColumn get mealType => text()(); // breakfast, lunch, dinner, snack
  IntColumn get servings => integer().withDefault(const Constant(2))();
  IntColumn get cookingTimeMinutes =>
      integer().withDefault(const Constant(30))();
  TextColumn get instructions => text().withDefault(const Constant(''))();
  TextColumn get tags => text().withDefault(const Constant('[]'))(); // JSON array
  TextColumn get imageUrl => text().nullable()();
  BoolColumn get isUserCreated =>
      boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
