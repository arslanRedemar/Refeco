import 'package:drift/drift.dart';

/// 질병별 일일 영양소 절대 상한선 마스터 테이블.
///
/// [diseaseKey]는 diseases.key와 동일한 값을 사용하며,
/// [nutrientKey]는 NutritionInfo 필드명과 일치합니다
/// (예: 'sodium', 'sugar', 'saturatedFat', 'protein', 'potassium' 등).
class DiseaseNutrientLimitsTable extends Table {
  @override
  String get tableName => 'disease_nutrient_limits';

  /// 질병 키 (diseases.key 참조)
  TextColumn get diseaseKey => text()();

  /// 영양소 키 (NutritionInfo 필드명과 일치)
  TextColumn get nutrientKey => text()();

  /// 일일 상한값
  RealColumn get maxValue => real()();

  /// 단위 ('mg', 'g' 등)
  TextColumn get unit => text()();

  @override
  Set<Column> get primaryKey => {diseaseKey, nutrientKey};
}
