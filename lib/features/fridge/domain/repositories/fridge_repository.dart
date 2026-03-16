import '../entities/fridge_item.dart';
import '../entities/fridge_leftover.dart';
import '../entities/ingredient.dart';

abstract interface class FridgeRepository {
  // ── 재료(FridgeItem) ───────────────────────────────────────────────────────
  Stream<List<FridgeItem>> watchAllItems();
  Future<List<FridgeItem>> getAllItems();
  Future<FridgeItem?> getItemById(String id);
  Future<List<FridgeItem>> getExpiringItems({int withinDays = 3});
  Future<String> addItem(FridgeItem item);
  Future<void> updateItem(FridgeItem item);
  Future<void> deleteItem(String id);
  Future<List<Ingredient>> getAllIngredients();
  Future<List<Ingredient>> searchIngredients(String query);
  Future<int> deleteExpiredItems();

  // ── 남은음식·반찬(FridgeLeftover) ────────────────────────────────────────
  Stream<List<FridgeLeftover>> watchAllLeftovers();
  Future<List<FridgeLeftover>> getAllLeftovers();
  Future<FridgeLeftover?> getLeftoverById(String id);
  Future<String> addLeftover(FridgeLeftover leftover);
  Future<void> updateLeftover(FridgeLeftover leftover);
  Future<void> deleteLeftover(String id);
}
