import 'package:drift/drift.dart';

/// 냉장고 남은음식·반찬 테이블
///
/// 기존 [FridgeItemsTable]은 ingredientId(마스터 재료)를 참조하는 반면,
/// 이 테이블은 자유 입력 이름([name])을 사용하며 레시피와 선택적으로 연결됩니다.
class FridgeLeftoversTable extends Table {
  @override
  String get tableName => 'fridge_leftovers';

  TextColumn get id => text()();
  TextColumn get name => text()();
  RealColumn get quantity => real()();
  TextColumn get unit => text()();
  DateTimeColumn get expirationDate => dateTime().nullable()();
  TextColumn get storageLocation =>
      text().withDefault(const Constant('refrigerator'))();
  TextColumn get notes => text().nullable()();

  /// 연결된 레시피 ID (nullable). 설정 시 해당 레시피의 영양소 데이터를 사용.
  TextColumn get linkedRecipeId => text().nullable()();

  /// 수동 입력 영양소 (레시피 미연결 시 사용)
  RealColumn get manualCalories => real().nullable()();
  RealColumn get manualProtein => real().nullable()();
  RealColumn get manualCarbohydrates => real().nullable()();
  RealColumn get manualFat => real().nullable()();

  DateTimeColumn get addedAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
