import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/reference_data_table.dart';

part 'reference_data_dao.g.dart';

@DriftAccessor(tables: [ReferenceDataTable])
class ReferenceDataDao extends DatabaseAccessor<AppDatabase>
    with _$ReferenceDataDaoMixin {
  ReferenceDataDao(super.db);

  Stream<List<ReferenceDataTableData>> watchByType(String type) =>
      (select(referenceDataTable)
            ..where((t) => t.type.equals(type))
            ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
          .watch();

  Future<List<ReferenceDataTableData>> getByType(String type) =>
      (select(referenceDataTable)
            ..where((t) => t.type.equals(type))
            ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
          .get();

  Future<void> insertAll(List<ReferenceDataTableCompanion> items) async {
    await batch(
        (b) => b.insertAllOnConflictUpdate(referenceDataTable, items));
  }
}
