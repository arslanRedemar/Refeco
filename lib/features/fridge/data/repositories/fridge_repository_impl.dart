import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';

import '../../../../database/app_database.dart'
    show
        FridgeItemsTableData,
        FridgeItemsTableCompanion,
        FridgeLeftoversTableData,
        FridgeLeftoversTableCompanion,
        IngredientsTableData;
import '../../../../database/daos/fridge_dao.dart';
import '../../../../database/daos/fridge_leftover_dao.dart';
import '../../../../database/daos/ingredient_dao.dart';
import '../../domain/entities/fridge_item.dart' as domain;
import '../../domain/entities/fridge_leftover.dart' as domain;
import '../../domain/entities/ingredient.dart' as domain;
import '../../domain/repositories/fridge_repository.dart';

const _tag = '[ReFeco][Fridge]';

class FridgeRepositoryImpl implements FridgeRepository {
  final FridgeDao _fridgeDao;
  final FridgeLeftoverDao _leftoverDao;
  final IngredientDao _ingredientDao;

  FridgeRepositoryImpl(this._fridgeDao, this._leftoverDao, this._ingredientDao);

  @override
  Stream<List<domain.FridgeItem>> watchAllItems() {
    return _fridgeDao.watchAllWithIngredients().map((items) =>
        items.map(_mapToFridgeItem).toList());
  }

  @override
  Future<List<domain.FridgeItem>> getAllItems() async {
    final items = await _fridgeDao.getAllWithIngredients();
    return items.map(_mapToFridgeItem).toList();
  }

  @override
  Future<domain.FridgeItem?> getItemById(String id) async {
    final item = await _fridgeDao.getByIdWithIngredient(id);
    if (item == null) return null;
    return _mapToFridgeItem(item);
  }

  @override
  Future<List<domain.FridgeItem>> getExpiringItems(
      {int withinDays = 3}) async {
    final before = DateTime.now().add(Duration(days: withinDays));
    final items = await _fridgeDao.getExpiringItems(before);
    return items.map(_mapToFridgeItem).toList();
  }

  @override
  Future<String> addItem(domain.FridgeItem item) async {
    try {
      final rowId = await _fridgeDao.insertItem(FridgeItemsTableCompanion(
        id: Value(item.id),
        ingredientId: Value(item.ingredientId),
        quantity: Value(item.quantity),
        unit: Value(item.unit),
        expirationDate: Value(item.expirationDate),
        storageLocation: Value(item.storageLocation),
        notes: Value(item.notes),
      ));
      debugPrint('$_tag ✓ addItem: id=${item.id}');
      return rowId.toString();
    } catch (e) {
      debugPrint('$_tag ✗ addItem failed: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateItem(domain.FridgeItem item) async {
    try {
      await _fridgeDao.updateItem(FridgeItemsTableData(
        id: item.id,
        ingredientId: item.ingredientId,
        quantity: item.quantity,
        unit: item.unit,
        expirationDate: item.expirationDate,
        storageLocation: item.storageLocation,
        notes: item.notes,
        addedAt: item.addedAt,
        updatedAt: DateTime.now(),
      ));
      debugPrint('$_tag ✓ updateItem: id=${item.id}');
    } catch (e) {
      debugPrint('$_tag ✗ updateItem failed: id=${item.id} $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteItem(String id) async {
    try {
      await _fridgeDao.deleteItem(id);
      debugPrint('$_tag ✓ deleteItem: id=$id');
    } catch (e) {
      debugPrint('$_tag ✗ deleteItem failed: id=$id $e');
      rethrow;
    }
  }

  @override
  Future<List<domain.Ingredient>> getAllIngredients() async {
    final ingredients = await _ingredientDao.getAll();
    return ingredients.map(_mapToIngredient).toList();
  }

  @override
  Future<List<domain.Ingredient>> searchIngredients(String query) async {
    final ingredients = await _ingredientDao.searchByName(query);
    return ingredients.map(_mapToIngredient).toList();
  }

  @override
  Future<int> deleteExpiredItems() async {
    try {
      final count = await _fridgeDao.deleteExpiredItems(DateTime.now());
      debugPrint('$_tag ✓ deleteExpiredItems: ${count}개 삭제');
      return count;
    } catch (e) {
      debugPrint('$_tag ✗ deleteExpiredItems failed: $e');
      rethrow;
    }
  }

  // ── 남은음식·반찬(FridgeLeftover) ────────────────────────────────────────

  @override
  Stream<List<domain.FridgeLeftover>> watchAllLeftovers() {
    return _leftoverDao
        .watchAll()
        .map((items) => items.map(_mapToLeftover).toList());
  }

  @override
  Future<List<domain.FridgeLeftover>> getAllLeftovers() async {
    final items = await _leftoverDao.getAll();
    return items.map(_mapToLeftover).toList();
  }

  @override
  Future<domain.FridgeLeftover?> getLeftoverById(String id) async {
    final item = await _leftoverDao.getById(id);
    if (item == null) return null;
    return _mapToLeftover(item);
  }

  @override
  Future<String> addLeftover(domain.FridgeLeftover leftover) async {
    try {
      await _leftoverDao.insert(FridgeLeftoversTableCompanion(
        id: Value(leftover.id),
        name: Value(leftover.name),
        quantity: Value(leftover.quantity),
        unit: Value(leftover.unit),
        expirationDate: Value(leftover.expirationDate),
        storageLocation: Value(leftover.storageLocation),
        notes: Value(leftover.notes),
        linkedRecipeId: Value(leftover.linkedRecipeId),
        manualCalories: Value(leftover.manualCalories),
        manualProtein: Value(leftover.manualProtein),
        manualCarbohydrates: Value(leftover.manualCarbohydrates),
        manualFat: Value(leftover.manualFat),
      ));
      debugPrint('$_tag ✓ addLeftover: id=${leftover.id} name="${leftover.name}"');
      return leftover.id;
    } catch (e) {
      debugPrint('$_tag ✗ addLeftover failed: $e');
      rethrow;
    }
  }

  @override
  Future<void> updateLeftover(domain.FridgeLeftover leftover) async {
    try {
      await _leftoverDao.updateItem(FridgeLeftoversTableData(
        id: leftover.id,
        name: leftover.name,
        quantity: leftover.quantity,
        unit: leftover.unit,
        expirationDate: leftover.expirationDate,
        storageLocation: leftover.storageLocation,
        notes: leftover.notes,
        linkedRecipeId: leftover.linkedRecipeId,
        manualCalories: leftover.manualCalories,
        manualProtein: leftover.manualProtein,
        manualCarbohydrates: leftover.manualCarbohydrates,
        manualFat: leftover.manualFat,
        addedAt: leftover.addedAt,
        updatedAt: DateTime.now(),
      ));
      debugPrint('$_tag ✓ updateLeftover: id=${leftover.id}');
    } catch (e) {
      debugPrint('$_tag ✗ updateLeftover failed: id=${leftover.id} $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteLeftover(String id) async {
    try {
      await _leftoverDao.deleteById(id);
      debugPrint('$_tag ✓ deleteLeftover: id=$id');
    } catch (e) {
      debugPrint('$_tag ✗ deleteLeftover failed: id=$id $e');
      rethrow;
    }
  }

  domain.FridgeLeftover _mapToLeftover(FridgeLeftoversTableData d) {
    return domain.FridgeLeftover(
      id: d.id,
      name: d.name,
      quantity: d.quantity,
      unit: d.unit,
      expirationDate: d.expirationDate,
      storageLocation: d.storageLocation,
      notes: d.notes,
      linkedRecipeId: d.linkedRecipeId,
      manualCalories: d.manualCalories,
      manualProtein: d.manualProtein,
      manualCarbohydrates: d.manualCarbohydrates,
      manualFat: d.manualFat,
      addedAt: d.addedAt,
      updatedAt: d.updatedAt,
    );
  }

  domain.FridgeItem _mapToFridgeItem(FridgeItemWithIngredient item) {
    return domain.FridgeItem(
      id: item.fridgeItem.id,
      ingredientId: item.fridgeItem.ingredientId,
      quantity: item.fridgeItem.quantity,
      unit: item.fridgeItem.unit,
      expirationDate: item.fridgeItem.expirationDate,
      storageLocation: item.fridgeItem.storageLocation,
      notes: item.fridgeItem.notes,
      addedAt: item.fridgeItem.addedAt,
      updatedAt: item.fridgeItem.updatedAt,
      ingredient: _mapToIngredient(item.ingredient),
    );
  }

  domain.Ingredient _mapToIngredient(IngredientsTableData i) {
    return domain.Ingredient(
      id: i.id,
      name: i.name,
      category: i.category,
      unit: i.unit,
      caloriesPer100g: i.caloriesPer100g,
      carbohydratesPer100g: i.carbohydratesPer100g,
      proteinPer100g: i.proteinPer100g,
      fatPer100g: i.fatPer100g,
      fiberPer100g: i.fiberPer100g,
      sodiumPer100g: i.sodiumPer100g,
      sugarPer100g: i.sugarPer100g,
      saturatedFatPer100g: i.saturatedFatPer100g,
      calciumPer100g: i.calciumPer100g,
      ironPer100g: i.ironPer100g,
      potassiumPer100g: i.potassiumPer100g,
      vitaminCPer100g: i.vitaminCPer100g,
      imageUrl: i.imageUrl,
      createdAt: i.createdAt,
    );
  }
}
