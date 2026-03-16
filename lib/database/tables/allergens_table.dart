import 'package:drift/drift.dart';

class AllergensTable extends Table {
  TextColumn get key => text()();
  TextColumn get nameKo => text()();
  TextColumn get keywordsJson => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {key};
}
