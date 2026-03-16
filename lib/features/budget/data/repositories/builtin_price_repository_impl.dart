import 'package:drift/drift.dart';

import '../../../../database/app_database.dart';
import '../../../../database/daos/price_dao.dart';
import '../../domain/entities/budget_entities.dart';
import '../../domain/repositories/price_repository.dart';

/// Repository implementation that merges JSON-file-based Korean market prices
/// with user-defined overrides stored in the local Drift database.
///
/// [jsonPrices] is loaded from `assets/data/ingredient_prices.json` at startup
/// and contains prices keyed by the exact ingredient names from
/// `assets/data/ingredients.json`.
///
/// Swap this implementation for a RemotePriceRepositoryImpl when an external
/// price API becomes available — only the provider binding needs to change.
class BuiltinPriceRepositoryImpl implements PriceRepository {
  final PriceDao _priceDao;

  /// Map of ingredientName → (pricePerUnit, unit, unitSize) loaded from JSON.
  final Map<String, (double price, String unit, double unitSize)> _jsonPrices;

  BuiltinPriceRepositoryImpl(this._priceDao, this._jsonPrices);

  /// Converts a DB row into an [IngredientPrice] entity.
  static IngredientPrice _fromRow(IngredientPricesTableData row) {
    return IngredientPrice(
      ingredientName: row.ingredientName,
      pricePerUnit: row.pricePerUnit,
      unit: row.unit,
      unitSize: row.unitSize,
      isUserDefined: row.isUserDefined,
    );
  }

  /// Converts a JSON entry into an [IngredientPrice] entity.
  static IngredientPrice _fromJson(
      String name, (double, String, double) data) {
    return IngredientPrice(
      ingredientName: name,
      pricePerUnit: data.$1,
      unit: data.$2,
      unitSize: data.$3,
      isUserDefined: false,
    );
  }

  @override
  Future<List<IngredientPrice>> getAllPrices() async {
    final dbRows = await _priceDao.getAllPrices();
    final dbMap = {for (final row in dbRows) row.ingredientName: _fromRow(row)};

    // Start with all JSON prices, then overlay DB overrides.
    final merged = <String, IngredientPrice>{};
    for (final entry in _jsonPrices.entries) {
      merged[entry.key] = _fromJson(entry.key, entry.value);
    }
    merged.addAll(dbMap);

    return merged.values.toList();
  }

  @override
  Future<IngredientPrice?> getPriceFor(String ingredientName) async {
    // 1. Check DB first (user overrides take priority).
    final dbRows = await _priceDao.getAllPrices();
    for (final row in dbRows) {
      if (_isMatch(row.ingredientName, ingredientName)) {
        return _fromRow(row);
      }
    }

    // 2. Exact match against JSON prices (ingredient names from ingredients.json).
    if (_jsonPrices.containsKey(ingredientName)) {
      return _fromJson(ingredientName, _jsonPrices[ingredientName]!);
    }

    // 3. Bidirectional partial match for recipe ingredient names that may differ
    //    slightly from the canonical ingredient name (e.g. "소고기 등심" → "소고기 안심").
    for (final entry in _jsonPrices.entries) {
      if (_isMatch(entry.key, ingredientName)) {
        return _fromJson(entry.key, entry.value);
      }
    }

    return null;
  }

  @override
  Future<void> upsertUserPrice({
    required String ingredientName,
    required double pricePerUnit,
    required String unit,
    required double unitSize,
  }) async {
    await _priceDao.upsertPrice(
      IngredientPricesTableCompanion(
        ingredientName: Value(ingredientName),
        pricePerUnit: Value(pricePerUnit),
        unit: Value(unit),
        unitSize: Value(unitSize),
        isUserDefined: const Value(true),
        updatedAt: Value(DateTime.now().millisecondsSinceEpoch),
      ),
    );
  }

  @override
  Future<void> resetUserPrice(String ingredientName) async {
    await _priceDao.deleteUserDefinedPrice(ingredientName);
  }

  @override
  Future<void> resetAllUserPrices() async {
    await _priceDao.deleteAllUserDefinedPrices();
  }

  /// Returns true when [storedKey] and [queryName] partially match each other.
  ///
  /// Matching is bidirectional so that e.g. '소고기 안심' matches '소고기'.
  static bool _isMatch(String storedKey, String queryName) {
    return queryName.contains(storedKey) || storedKey.contains(queryName);
  }
}
