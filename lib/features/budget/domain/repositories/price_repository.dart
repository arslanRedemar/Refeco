import '../entities/budget_entities.dart';

/// Abstract interface for ingredient price data access.
///
/// The swap point architecture allows switching between:
/// - [BuiltinPriceRepositoryImpl]: hardcoded Korean market prices + DB overrides
/// - RemotePriceRepositoryImpl (future): external price API
abstract class PriceRepository {
  /// Returns the merged list of all ingredient prices.
  ///
  /// Builtin hardcoded defaults are merged with user-defined DB overrides.
  /// When both sources contain the same ingredient name, the DB value wins.
  Future<List<IngredientPrice>> getAllPrices();

  /// Looks up the price for the ingredient with the given [ingredientName].
  ///
  /// Uses partial matching: returns a price if either the stored key contains
  /// [ingredientName] or [ingredientName] contains the stored key.
  /// Returns null when no match is found.
  Future<IngredientPrice?> getPriceFor(String ingredientName);

  /// Saves or updates a user-defined price override in the local database.
  Future<void> upsertUserPrice({
    required String ingredientName,
    required double pricePerUnit,
    required String unit,
    required double unitSize,
  });

  /// Removes the user-defined price override for [ingredientName].
  ///
  /// After deletion the builtin default price (if any) becomes active again.
  Future<void> resetUserPrice(String ingredientName);

  /// Removes all user-defined price overrides from the local database.
  Future<void> resetAllUserPrices();
}
