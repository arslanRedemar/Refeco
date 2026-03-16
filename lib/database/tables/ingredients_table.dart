import 'package:drift/drift.dart';

class IngredientsTable extends Table {
  @override
  String get tableName => 'ingredients';

  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get category => text()(); // 채소, 육류, 해산물, 유제품, 곡물, 기타
  TextColumn get unit => text()(); // g, ml, 개, 컵 등
  RealColumn get caloriesPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get carbohydratesPer100g =>
      real().withDefault(const Constant(0.0))();
  RealColumn get proteinPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get fatPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get fiberPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get sodiumPer100g => real().withDefault(const Constant(0.0))();
  // ── 추가 영양소 (NutritionReport와 매핑되는 필드) ──────────────────────
  RealColumn get sugarPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get saturatedFatPer100g =>
      real().withDefault(const Constant(0.0))();
  RealColumn get calciumPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get ironPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get potassiumPer100g =>
      real().withDefault(const Constant(0.0))();
  RealColumn get vitaminCPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminAPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminDPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get cholesterolPer100g =>
      real().withDefault(const Constant(0.0))();
  RealColumn get transFatPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get zincPer100g => real().withDefault(const Constant(0.0))();
  RealColumn get phosphorusPer100g =>
      real().withDefault(const Constant(0.0))();
  RealColumn get folatePer100g => real().withDefault(const Constant(0.0))();
  RealColumn get vitaminB12Per100g =>
      real().withDefault(const Constant(0.0))();
  // 개수 단위(개/모/봉지 등) 재료의 1단위 그램 환산값 (nullable)
  RealColumn get gramsPerUnit => real().nullable()();
  TextColumn get imageUrl => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
