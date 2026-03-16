import 'package:drift/drift.dart';

class DietaryPreferencesTable extends Table {
  TextColumn get key => text()();
  TextColumn get nameKo => text()();
  TextColumn get description => text().nullable()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {key};
}
