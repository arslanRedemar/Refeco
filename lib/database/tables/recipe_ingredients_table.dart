import 'package:drift/drift.dart';

import 'recipes_table.dart';
import 'ingredients_table.dart';

class RecipeIngredientsTable extends Table {
  @override
  String get tableName => 'recipe_ingredients';

  TextColumn get id => text()();
  TextColumn get recipeId => text().references(RecipesTable, #id)();
  TextColumn get ingredientId =>
      text().references(IngredientsTable, #id)();
  RealColumn get quantity => real()();
  TextColumn get unit => text()();
  BoolColumn get isOptional =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
