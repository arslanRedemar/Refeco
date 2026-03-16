import 'package:drift/drift.dart';

import 'ingredients_table.dart';

class FridgeItemsTable extends Table {
  @override
  String get tableName => 'fridge_items';

  TextColumn get id => text()();
  TextColumn get ingredientId =>
      text().references(IngredientsTable, #id)();
  RealColumn get quantity => real()();
  TextColumn get unit => text()(); // g, ml, 개, 컵 등
  DateTimeColumn get expirationDate => dateTime().nullable()();
  TextColumn get storageLocation => text().withDefault(
      const Constant('refrigerator'))(); // refrigerator, freezer, room_temp
  TextColumn get notes => text().nullable()();
  DateTimeColumn get addedAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
