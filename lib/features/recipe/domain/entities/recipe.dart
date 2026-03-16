import 'package:freezed_annotation/freezed_annotation.dart';

import 'recipe_ingredient.dart';
import 'nutrition_info.dart';

part 'recipe.freezed.dart';

@freezed
class Recipe with _$Recipe {
  const factory Recipe({
    required String id,
    required String name,
    @Default('') String description,
    required String category,
    @Default(['breakfast', 'lunch', 'dinner']) List<String> mealTypes,
    @Default(2) int servings,
    @Default(30) int cookingTimeMinutes,
    @Default('') String instructions,
    @Default([]) List<String> tags,
    String? imageUrl,
    @Default(false) bool isUserCreated,
    required DateTime createdAt,
    @Default([]) List<RecipeIngredient> ingredients,
    NutritionInfo? nutritionInfo,
  }) = _Recipe;

  const Recipe._();

  static String mealTypeToLabel(String type) {
    switch (type) {
      case 'breakfast':
        return '아침';
      case 'lunch':
        return '점심';
      case 'dinner':
        return '저녁';
      case 'snack':
        return '간식';
      default:
        return type;
    }
  }

  String get mealTypeLabel =>
      mealTypes.map(mealTypeToLabel).join('·');
}
