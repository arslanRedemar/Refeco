import '../entities/recipe.dart';

abstract interface class RecipeRepository {
  Stream<List<Recipe>> watchAll();
  Future<List<Recipe>> getAll();

  /// 필터와 페이지네이션을 적용한 레시피 목록을 반환한다.
  /// 각 레시피는 재료 및 영양 정보(NutritionInfo)를 포함한다.
  Future<List<Recipe>> getPage({
    required int pageSize,
    required int offset,
    String searchQuery = '',
    String category = 'all',
    String mealType = 'all',
  });

  Future<Recipe?> getById(String id);
  Future<List<Recipe>> getByMealType(String mealType);
  Future<String> addRecipe(Recipe recipe);
  Future<void> updateRecipe(Recipe recipe);
  Future<void> deleteRecipe(String id);
}
