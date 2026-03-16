import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/foundation.dart';

import 'tables/ingredients_table.dart';
import 'tables/fridge_items_table.dart';
import 'tables/fridge_leftovers_table.dart';
import 'tables/recipes_table.dart';
import 'tables/recipe_ingredients_table.dart';
import 'tables/nutrition_info_table.dart';
import 'tables/meal_plans_table.dart';
import 'tables/meal_plan_entries_table.dart';
import 'tables/health_profiles_table.dart';
import 'tables/health_restrictions_table.dart';
import 'tables/user_nutrition_goals_table.dart';
import 'tables/users_table.dart';
import 'tables/ingredient_prices_table.dart';
import 'tables/consumption_logs_table.dart';
import 'tables/diseases_table.dart';
import 'tables/allergens_table.dart';
import 'tables/dietary_preferences_table.dart';
import 'tables/reference_data_table.dart';
import 'tables/disease_nutrient_limits_table.dart';
import 'daos/ingredient_dao.dart';
import 'daos/fridge_dao.dart';
import 'daos/fridge_leftover_dao.dart';
import 'daos/recipe_dao.dart';
import 'daos/nutrition_dao.dart';
import 'daos/meal_plan_dao.dart';
import 'daos/health_profile_dao.dart';
import 'daos/user_nutrition_goals_dao.dart';
import 'daos/user_dao.dart';
import 'daos/price_dao.dart';
import 'daos/consumption_log_dao.dart';
import 'daos/diseases_dao.dart';
import 'daos/allergens_dao.dart';
import 'daos/dietary_preferences_dao.dart';
import 'daos/reference_data_dao.dart';
import 'daos/disease_nutrient_limits_dao.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    IngredientsTable,
    FridgeItemsTable,
    FridgeLeftoversTable,
    RecipesTable,
    RecipeIngredientsTable,
    NutritionInfoTable,
    MealPlansTable,
    MealPlanEntriesTable,
    HealthProfilesTable,
    HealthRestrictionsTable,
    UserNutritionGoalsTable,
    UsersTable,
    IngredientPricesTable,
    ConsumptionLogsTable,
    DiseasesTable,
    AllergensTable,
    DietaryPreferencesTable,
    ReferenceDataTable,
    DiseaseNutrientLimitsTable,
  ],
  daos: [
    IngredientDao,
    FridgeDao,
    FridgeLeftoverDao,
    RecipeDao,
    NutritionDao,
    MealPlanDao,
    HealthProfileDao,
    UserNutritionGoalsDao,
    UserDao,
    PriceDao,
    ConsumptionLogDao,
    DiseasesDao,
    AllergensDao,
    DietaryPreferencesDao,
    ReferenceDataDao,
    DiseaseNutrientLimitsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ??
            driftDatabase(
              name: 'refeco',
              web: kIsWeb
                  ? DriftWebOptions(
                      sqlite3Wasm: Uri.parse('sqlite3.wasm'),
                      driftWorker: Uri.parse('drift_worker.js'),
                    )
                  : null,
            ));

  @override
  int get schemaVersion => 15;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDiseaseNutrientLimits(m.database);
        },
        onUpgrade: (m, from, to) async {
          // v1 → v2: add user_nutrition_goals table
          if (from < 2) {
            await m.createTable(userNutritionGoalsTable);
          }
          // v2 → v3: add users table for local auth
          if (from < 3) {
            await m.createTable(usersTable);
          }
          // v3 → v4: add ingredient_prices table for budget feature
          if (from < 4) {
            await m.createTable(ingredientPricesTable);
          }
          // v4 → v5: add extended nutrition columns to ingredients
          // (sugar, saturatedFat, calcium, iron, potassium, vitaminC)
          if (from < 5) {
            await m.addColumn(
                ingredientsTable, ingredientsTable.sugarPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.saturatedFatPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.calciumPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.ironPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.potassiumPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.vitaminCPer100g);
          }
          // v5 → v6: meal_type single string → JSON array in recipes
          if (from < 6) {
            await m.database.customStatement(
              "UPDATE recipes SET meal_type = '[\"snack\"]' "
              "WHERE meal_type = 'snack'",
            );
            await m.database.customStatement(
              "UPDATE recipes SET meal_type = '[\"breakfast\",\"lunch\",\"dinner\"]' "
              "WHERE meal_type NOT LIKE '[%'",
            );
          }
          // v6 → v7: add consumption_logs table + is_consumed column to meal_plan_entries
          if (from < 7) {
            await m.createTable(consumptionLogsTable);
            await m.addColumn(
                mealPlanEntriesTable, mealPlanEntriesTable.isConsumed);
          }
          // v7 → v8: add 8 new nutrient columns across 3 tables
          // nutrition_info: zinc, phosphorus, folate, vitaminB12
          // ingredients: vitaminA, vitaminD, cholesterol, transFat, zinc, phosphorus, folate, vitaminB12
          // consumption_logs: cholesterol, transFat, zinc, phosphorus, vitaminA, vitaminD, folate, vitaminB12
          if (from < 8) {
            await m.addColumn(
                nutritionInfoTable, nutritionInfoTable.zinc);
            await m.addColumn(
                nutritionInfoTable, nutritionInfoTable.phosphorus);
            await m.addColumn(
                nutritionInfoTable, nutritionInfoTable.folate);
            await m.addColumn(
                nutritionInfoTable, nutritionInfoTable.vitaminB12);

            await m.addColumn(
                ingredientsTable, ingredientsTable.vitaminAPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.vitaminDPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.cholesterolPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.transFatPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.zincPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.phosphorusPer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.folatePer100g);
            await m.addColumn(
                ingredientsTable, ingredientsTable.vitaminB12Per100g);

            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.cholesterol);
            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.transFat);
            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.zinc);
            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.phosphorus);
            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.vitaminA);
            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.vitaminD);
            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.folate);
            await m.addColumn(
                consumptionLogsTable, consumptionLogsTable.vitaminB12);
          }
          // v8 → v9: add master data tables for diseases, allergens,
          // dietary preferences, and reference data (categories, units, etc.)
          if (from < 9) {
            await m.createTable(diseasesTable);
            await m.createTable(allergensTable);
            await m.createTable(dietaryPreferencesTable);
            await m.createTable(referenceDataTable);
          }
          // v9 → v10: add gramsPerUnit to ingredients for count-unit conversion
          if (from < 10) {
            await m.addColumn(
                ingredientsTable, ingredientsTable.gramsPerUnit);
          }
          // v10 → v11: add dishRole to meal_plan_entries for multi-dish support
          if (from < 11) {
            await m.addColumn(
                mealPlanEntriesTable, mealPlanEntriesTable.dishRole);
          }
          // v11 → v12: add fridge_leftovers table + leftoverItemId to meal_plan_entries
          if (from < 12) {
            await m.createTable(fridgeLeftoversTable);
            await m.addColumn(
                mealPlanEntriesTable, mealPlanEntriesTable.leftoverItemId);
          }
          // v12 → v13: add disease_nutrient_limits table + seed data
          if (from < 13) {
            await m.createTable(diseaseNutrientLimitsTable);
            await _seedDiseaseNutrientLimits(m.database);
          }
          // v13 → v14: add gram-based portion columns to meal_plan_entries
          if (from < 14) {
            await m.addColumn(
                mealPlanEntriesTable, mealPlanEntriesTable.gramQuantity);
            await m.addColumn(
                mealPlanEntriesTable, mealPlanEntriesTable.gramsPerServing);
          }
          // v14 → v15: servings 타입 INTEGER → REAL (소수점 인분 지원).
          // SQLite는 INTEGER/REAL 상호 호환이므로 추가 SQL 불필요.
          // (컬럼 정의만 RealColumn으로 변경됨)
        },
      );

  /// 질병별 영양소 일일 상한선 기본 데이터를 삽입합니다.
  /// onCreate 및 v12→v13 마이그레이션에서 모두 호출됩니다.
  /// INSERT OR REPLACE 로 실행되므로 중복 실행에 안전합니다.
  static Future<void> _seedDiseaseNutrientLimits(
      DatabaseConnectionUser db) async {
    await db.customStatement('''
      INSERT OR REPLACE INTO disease_nutrient_limits
        (disease_key, nutrient_key, max_value, unit)
      VALUES
        -- 고혈압: 나트륨 2000mg/일 (WHO 권장)
        ('hypertension',   'sodium',        2000.0, 'mg'),
        -- 당뇨: 첨가당 25g/일 (WHO 5%/2000kcal), 탄수화물 150g/일
        ('diabetes',       'sugar',           25.0, 'g'),
        ('diabetes',       'carbohydrates',  150.0, 'g'),
        -- 고지혈증: 포화지방 15g/일 (AHA 7%/2000kcal), 콜레스테롤 200mg/일
        ('hyperlipidemia', 'saturatedFat',   15.0, 'g'),
        ('hyperlipidemia', 'cholesterol',   200.0, 'mg'),
        -- 신장 질환: 단백질 50g/일 (CKD 0.6~0.8g/kg), 칼륨 2000mg/일
        ('kidney_disease', 'protein',        50.0, 'g'),
        ('kidney_disease', 'potassium',    2000.0, 'mg')
    ''');
  }
}
