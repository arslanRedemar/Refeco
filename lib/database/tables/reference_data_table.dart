import 'package:drift/drift.dart';

/// 단순 키-값 참조 데이터 (카테고리, 식사유형, 단위, 보관장소 등)
class ReferenceDataTable extends Table {
  TextColumn get type => text()();
  TextColumn get key => text()();
  TextColumn get nameKo => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {type, key};
}
