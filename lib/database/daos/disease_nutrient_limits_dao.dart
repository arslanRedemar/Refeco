import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/disease_nutrient_limits_table.dart';

part 'disease_nutrient_limits_dao.g.dart';

@DriftAccessor(tables: [DiseaseNutrientLimitsTable])
class DiseaseNutrientLimitsDao
    extends DatabaseAccessor<AppDatabase>
    with _$DiseaseNutrientLimitsDaoMixin {
  DiseaseNutrientLimitsDao(super.db);

  /// 전체 제한 목록을 조회합니다.
  Future<List<DiseaseNutrientLimitsTableData>> getAll() =>
      select(diseaseNutrientLimitsTable).get();

  /// 특정 질병의 제한 목록을 조회합니다.
  Future<List<DiseaseNutrientLimitsTableData>> getByDiseaseKey(
      String diseaseKey) =>
      (select(diseaseNutrientLimitsTable)
            ..where((t) => t.diseaseKey.equals(diseaseKey)))
          .get();

  /// 전체 제한 목록을 { 질병키 → { 영양소키 → 상한값 } } 맵으로 반환합니다.
  ///
  /// [GenerateMealPlan]에서 하드코딩 없이 DB 데이터를 사용하기 위해 사용됩니다.
  Future<Map<String, Map<String, double>>> getAllAsMap() async {
    final rows = await getAll();
    final result = <String, Map<String, double>>{};
    for (final row in rows) {
      result.putIfAbsent(row.diseaseKey, () => {})[row.nutrientKey] =
          row.maxValue;
    }
    return result;
  }

  /// 시드 데이터 삽입 (conflict 시 덮어씀).
  Future<void> insertAll(
      List<DiseaseNutrientLimitsTableCompanion> items) async {
    await batch(
        (b) => b.insertAllOnConflictUpdate(diseaseNutrientLimitsTable, items));
  }
}
