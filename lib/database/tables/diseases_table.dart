import 'package:drift/drift.dart';

class DiseasesTable extends Table {
  TextColumn get key => text()();
  TextColumn get nameKo => text()();
  TextColumn get category => text()();
  TextColumn get summary => text().nullable()();
  BoolColumn get hasNutrientRestrictions =>
      boolean().withDefault(const Constant(false))();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {key};
}
