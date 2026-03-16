import 'package:drift/drift.dart';

import 'health_profiles_table.dart';

class HealthRestrictionsTable extends Table {
  @override
  String get tableName => 'health_restrictions';

  TextColumn get id => text()();
  TextColumn get healthProfileId =>
      text().references(HealthProfilesTable, #id)();
  TextColumn get nutrientKey => text()(); // sodium, sugar, fat 등
  RealColumn get maxValue => real()(); // 일일 상한값
  TextColumn get unit => text()(); // mg, g 등
  TextColumn get reason => text().nullable()(); // 제한 이유 (고혈압, 당뇨 등)
  BoolColumn get isEnabled =>
      boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}
