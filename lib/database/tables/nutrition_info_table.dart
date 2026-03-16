import 'package:drift/drift.dart';

import 'recipes_table.dart';

class NutritionInfoTable extends Table {
  @override
  String get tableName => 'nutrition_info';

  TextColumn get id => text()();
  TextColumn get recipeId =>
      text().references(RecipesTable, #id)();
  RealColumn get calories => real().withDefault(const Constant(0.0))();
  RealColumn get carbohydrates => real().withDefault(const Constant(0.0))();
  RealColumn get protein => real().withDefault(const Constant(0.0))();
  RealColumn get fat => real().withDefault(const Constant(0.0))();
  RealColumn get fiber => real().withDefault(const Constant(0.0))();
  RealColumn get sugar => real().withDefault(const Constant(0.0))();
  RealColumn get saturatedFat => real().withDefault(const Constant(0.0))();
  RealColumn get transFat => real().withDefault(const Constant(0.0))();
  RealColumn get cholesterol => real().withDefault(const Constant(0.0))();
  RealColumn get sodium => real().withDefault(const Constant(0.0))();
  RealColumn get potassium => real().withDefault(const Constant(0.0))();
  RealColumn get calcium => real().withDefault(const Constant(0.0))();
  RealColumn get iron => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminA => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminC => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminD => real().withDefault(const Constant(0.0))();
  RealColumn get zinc => real().withDefault(const Constant(0.0))();
  RealColumn get phosphorus => real().withDefault(const Constant(0.0))();
  RealColumn get folate => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminB12 => real().withDefault(const Constant(0.0))();

  @override
  Set<Column> get primaryKey => {id};
}
