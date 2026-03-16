import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/fridge_leftovers_table.dart';

part 'fridge_leftover_dao.g.dart';

@DriftAccessor(tables: [FridgeLeftoversTable])
class FridgeLeftoverDao extends DatabaseAccessor<AppDatabase>
    with _$FridgeLeftoverDaoMixin {
  FridgeLeftoverDao(super.db);

  /// 모든 남은음식·반찬을 추가일 내림차순으로 실시간 스트림
  Stream<List<FridgeLeftoversTableData>> watchAll() =>
      (select(fridgeLeftoversTable)
            ..orderBy([(t) => OrderingTerm.desc(t.addedAt)]))
          .watch();

  /// 모든 남은음식·반찬을 추가일 내림차순으로 조회
  Future<List<FridgeLeftoversTableData>> getAll() =>
      (select(fridgeLeftoversTable)
            ..orderBy([(t) => OrderingTerm.desc(t.addedAt)]))
          .get();

  /// ID로 단건 조회
  Future<FridgeLeftoversTableData?> getById(String id) =>
      (select(fridgeLeftoversTable)..where((t) => t.id.equals(id)))
          .getSingleOrNull();

  /// 삽입
  Future<int> insert(FridgeLeftoversTableCompanion companion) =>
      into(fridgeLeftoversTable).insert(companion);

  /// 수정
  Future<bool> updateItem(FridgeLeftoversTableData data) =>
      (update(fridgeLeftoversTable)..where((t) => t.id.equals(data.id)))
          .write(FridgeLeftoversTableCompanion(
            name: Value(data.name),
            quantity: Value(data.quantity),
            unit: Value(data.unit),
            expirationDate: Value(data.expirationDate),
            storageLocation: Value(data.storageLocation),
            notes: Value(data.notes),
            linkedRecipeId: Value(data.linkedRecipeId),
            manualCalories: Value(data.manualCalories),
            manualProtein: Value(data.manualProtein),
            manualCarbohydrates: Value(data.manualCarbohydrates),
            manualFat: Value(data.manualFat),
            updatedAt: Value(DateTime.now()),
          ))
          .then((n) => n > 0);

  /// 삭제
  Future<int> deleteById(String id) =>
      (delete(fridgeLeftoversTable)..where((t) => t.id.equals(id))).go();

  /// linkedRecipeId만 단독 업데이트 (null → 연결 복구용)
  Future<void> patchLinkedRecipeId(String id, String recipeId) =>
      (update(fridgeLeftoversTable)..where((t) => t.id.equals(id)))
          .write(FridgeLeftoversTableCompanion(
            linkedRecipeId: Value(recipeId),
            updatedAt: Value(DateTime.now()),
          ));

  /// 만료된 항목 일괄 삭제 ([before] 이전 유통기한)
  Future<int> deleteExpired(DateTime before) =>
      (delete(fridgeLeftoversTable)
            ..where((t) => t.expirationDate.isSmallerThan(Variable(before))))
          .go();
}
