import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/providers/core_providers.dart';
import '../../../../database/app_database.dart';

part 'master_data_providers.g.dart';

@riverpod
Stream<List<DiseasesTableData>> diseases(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.diseasesDao.watchAll();
}

@riverpod
Stream<List<AllergensTableData>> allergens(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.allergensDao.watchAll();
}

@riverpod
Stream<List<DietaryPreferencesTableData>> dietaryPreferences(Ref ref) {
  final db = ref.watch(appDatabaseProvider);
  return db.dietaryPreferencesDao.watchAll();
}

@riverpod
Future<List<ReferenceDataTableData>> referenceData(
    Ref ref, String type) async {
  final db = ref.watch(appDatabaseProvider);
  return db.referenceDataDao.getByType(type);
}

@riverpod
Future<List<String>> recipeCategories(Ref ref) async {
  final db = ref.watch(appDatabaseProvider);
  final rows = await db.referenceDataDao.getByType('recipe_category');
  return rows.map((r) => r.key).toList();
}

@riverpod
Future<List<String>> ingredientCategories(Ref ref) async {
  final db = ref.watch(appDatabaseProvider);
  final rows = await db.referenceDataDao.getByType('ingredient_category');
  return rows.map((r) => r.key).toList();
}

@riverpod
Future<List<ReferenceDataTableData>> mealTypes(Ref ref) async {
  final db = ref.watch(appDatabaseProvider);
  return db.referenceDataDao.getByType('meal_type');
}

@riverpod
Future<List<ReferenceDataTableData>> storageLocations(Ref ref) async {
  final db = ref.watch(appDatabaseProvider);
  return db.referenceDataDao.getByType('storage_location');
}

@riverpod
Future<List<String>> units(Ref ref) async {
  final db = ref.watch(appDatabaseProvider);
  final rows = await db.referenceDataDao.getByType('unit');
  return rows.map((r) => r.key).toList();
}
