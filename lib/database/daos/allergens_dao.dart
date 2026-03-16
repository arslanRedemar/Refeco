import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/allergens_table.dart';

part 'allergens_dao.g.dart';

@DriftAccessor(tables: [AllergensTable])
class AllergensDao extends DatabaseAccessor<AppDatabase>
    with _$AllergensDaoMixin {
  AllergensDao(super.db);

  Stream<List<AllergensTableData>> watchAll() => (select(allergensTable)
        ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
      .watch();

  Future<List<AllergensTableData>> getAll() => (select(allergensTable)
        ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
      .get();

  Future<void> insertAll(List<AllergensTableCompanion> items) async {
    await batch((b) => b.insertAllOnConflictUpdate(allergensTable, items));
  }
}
