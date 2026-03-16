import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/ingredient_prices_table.dart';

part 'price_dao.g.dart';

/// Data Access Object for ingredient price overrides.
///
/// Provides reactive streaming and CRUD operations against
/// [IngredientPricesTable].
@DriftAccessor(tables: [IngredientPricesTable])
class PriceDao extends DatabaseAccessor<AppDatabase> with _$PriceDaoMixin {
  PriceDao(super.db);

  /// Returns a live stream of all rows in [IngredientPricesTable].
  Stream<List<IngredientPricesTableData>> watchAllPrices() =>
      select(ingredientPricesTable).watch();

  /// Retrieves all rows as a one-shot list.
  Future<List<IngredientPricesTableData>> getAllPrices() =>
      select(ingredientPricesTable).get();

  /// Inserts or replaces an ingredient price row.
  Future<void> upsertPrice(IngredientPricesTableCompanion companion) async {
    await into(ingredientPricesTable).insertOnConflictUpdate(companion);
  }

  /// Deletes the row for [ingredientName] only when [isUserDefined] is true.
  ///
  /// System-defined rows (if any) are left untouched.
  Future<void> deleteUserDefinedPrice(String ingredientName) async {
    await (delete(ingredientPricesTable)
          ..where(
            (t) =>
                t.ingredientName.equals(ingredientName) &
                t.isUserDefined.equals(true),
          ))
        .go();
  }

  /// Deletes ALL rows where [isUserDefined] is true.
  Future<void> deleteAllUserDefinedPrices() async {
    await (delete(ingredientPricesTable)
          ..where((t) => t.isUserDefined.equals(true)))
        .go();
  }
}
