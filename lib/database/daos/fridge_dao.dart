import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/fridge_items_table.dart';
import '../tables/ingredients_table.dart';

part 'fridge_dao.g.dart';

class FridgeItemWithIngredient {
  final FridgeItemsTableData fridgeItem;
  final IngredientsTableData ingredient;

  FridgeItemWithIngredient({
    required this.fridgeItem,
    required this.ingredient,
  });
}

@DriftAccessor(tables: [FridgeItemsTable, IngredientsTable])
class FridgeDao extends DatabaseAccessor<AppDatabase>
    with _$FridgeDaoMixin {
  FridgeDao(super.db);

  Stream<List<FridgeItemWithIngredient>> watchAllWithIngredients() {
    final query = select(fridgeItemsTable).join([
      innerJoin(
        ingredientsTable,
        ingredientsTable.id.equalsExp(fridgeItemsTable.ingredientId),
      ),
    ]);

    return query.watch().map((rows) => rows
        .map((row) => FridgeItemWithIngredient(
              fridgeItem: row.readTable(fridgeItemsTable),
              ingredient: row.readTable(ingredientsTable),
            ))
        .toList());
  }

  Future<List<FridgeItemWithIngredient>> getAllWithIngredients() async {
    final query = select(fridgeItemsTable).join([
      innerJoin(
        ingredientsTable,
        ingredientsTable.id.equalsExp(fridgeItemsTable.ingredientId),
      ),
    ]);

    final rows = await query.get();
    return rows
        .map((row) => FridgeItemWithIngredient(
              fridgeItem: row.readTable(fridgeItemsTable),
              ingredient: row.readTable(ingredientsTable),
            ))
        .toList();
  }

  Future<FridgeItemWithIngredient?> getByIdWithIngredient(String id) async {
    final query = select(fridgeItemsTable).join([
      innerJoin(
        ingredientsTable,
        ingredientsTable.id.equalsExp(fridgeItemsTable.ingredientId),
      ),
    ])
      ..where(fridgeItemsTable.id.equals(id));

    final row = await query.getSingleOrNull();
    if (row == null) return null;

    return FridgeItemWithIngredient(
      fridgeItem: row.readTable(fridgeItemsTable),
      ingredient: row.readTable(ingredientsTable),
    );
  }

  Future<List<FridgeItemWithIngredient>> getExpiringItems(
      DateTime before) async {
    final query = select(fridgeItemsTable).join([
      innerJoin(
        ingredientsTable,
        ingredientsTable.id.equalsExp(fridgeItemsTable.ingredientId),
      ),
    ])
      ..where(fridgeItemsTable.expirationDate.isSmallerOrEqualValue(before));

    final rows = await query.get();
    return rows
        .map((row) => FridgeItemWithIngredient(
              fridgeItem: row.readTable(fridgeItemsTable),
              ingredient: row.readTable(ingredientsTable),
            ))
        .toList();
  }

  Future<int> insertItem(FridgeItemsTableCompanion companion) =>
      into(fridgeItemsTable).insert(companion);

  Future<bool> updateItem(FridgeItemsTableData item) =>
      (update(fridgeItemsTable)..where((t) => t.id.equals(item.id)))
          .write(FridgeItemsTableCompanion(
            quantity: Value(item.quantity),
            unit: Value(item.unit),
            expirationDate: Value(item.expirationDate),
            storageLocation: Value(item.storageLocation),
            notes: Value(item.notes),
            updatedAt: Value(item.updatedAt),
          ))
          .then((n) => n > 0);

  Future<int> deleteItem(String id) =>
      (delete(fridgeItemsTable)..where((t) => t.id.equals(id))).go();

  Future<List<FridgeItemsTableData>> getAllItems() =>
      select(fridgeItemsTable).get();

  Future<int> deleteExpiredItems(DateTime before) =>
      (delete(fridgeItemsTable)
            ..where((t) => t.expirationDate.isSmallerThanValue(before)))
          .go();
}
