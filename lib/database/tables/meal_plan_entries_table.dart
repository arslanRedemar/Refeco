import 'package:drift/drift.dart';

import 'meal_plans_table.dart';
import 'recipes_table.dart';

class MealPlanEntriesTable extends Table {
  @override
  String get tableName => 'meal_plan_entries';

  TextColumn get id => text()();
  TextColumn get mealPlanId =>
      text().references(MealPlansTable, #id)();
  TextColumn get recipeId =>
      text().references(RecipesTable, #id)();
  DateTimeColumn get date => dateTime()();
  TextColumn get mealType => text()(); // breakfast, lunch, dinner, snack
  RealColumn get servings => real().withDefault(const Constant(1.0))();
  TextColumn get notes => text().nullable()();

  /// Whether this meal plan entry has been marked as consumed by the user.
  BoolColumn get isConsumed =>
      boolean().withDefault(const Constant(false))();

  /// Role of the dish within a meal: 'main', 'side', 'dessert', or null (treated as main).
  TextColumn get dishRole => text().nullable()();

  /// 남은음식·반찬 항목 ID (nullable). 설정 시 레시피가 아닌 남은음식 entry로 처리됨.
  /// [recipeId] 에도 동일 값을 sentinel로 저장하여 기존 쿼리와 호환성 유지.
  TextColumn get leftoverItemId => text().nullable()();

  /// 사용자가 입력한 gram 양 (nullable). 설정 시 gram 모드로 칼로리 계산.
  RealColumn get gramQuantity => real().nullable()();

  /// 레시피 1인분의 그람 수 (재료 합산 계산값, nullable).
  RealColumn get gramsPerServing => real().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
