import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/diseases_table.dart';

part 'diseases_dao.g.dart';

@DriftAccessor(tables: [DiseasesTable])
class DiseasesDao extends DatabaseAccessor<AppDatabase>
    with _$DiseasesDaoMixin {
  DiseasesDao(super.db);

  Stream<List<DiseasesTableData>> watchAll() => (select(diseasesTable)
        ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
      .watch();

  Future<List<DiseasesTableData>> getAll() => (select(diseasesTable)
        ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
      .get();

  Future<List<DiseasesTableData>> getByCategory(String category) =>
      (select(diseasesTable)
            ..where((t) => t.category.equals(category))
            ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
          .get();

  Future<void> insertAll(List<DiseasesTableCompanion> items) async {
    await batch((b) => b.insertAllOnConflictUpdate(diseasesTable, items));
  }
}
