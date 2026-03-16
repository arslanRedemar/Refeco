import 'package:drift/drift.dart';
import '../app_database.dart';
import '../tables/dietary_preferences_table.dart';

part 'dietary_preferences_dao.g.dart';

@DriftAccessor(tables: [DietaryPreferencesTable])
class DietaryPreferencesDao extends DatabaseAccessor<AppDatabase>
    with _$DietaryPreferencesDaoMixin {
  DietaryPreferencesDao(super.db);

  Stream<List<DietaryPreferencesTableData>> watchAll() =>
      (select(dietaryPreferencesTable)
            ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
          .watch();

  Future<List<DietaryPreferencesTableData>> getAll() =>
      (select(dietaryPreferencesTable)
            ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
          .get();

  Future<void> insertAll(List<DietaryPreferencesTableCompanion> items) async {
    await batch(
        (b) => b.insertAllOnConflictUpdate(dietaryPreferencesTable, items));
  }
}
