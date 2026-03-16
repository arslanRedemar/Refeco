import 'package:freezed_annotation/freezed_annotation.dart';

part 'recipe_ingredient.freezed.dart';

@freezed
class RecipeIngredient with _$RecipeIngredient {
  const factory RecipeIngredient({
    required String id,
    required String recipeId,
    required String ingredientId,
    required double quantity,
    required String unit,
    @Default(false) bool isOptional,
    // 조인된 정보
    String? ingredientName,
    String? ingredientCategory,
  }) = _RecipeIngredient;
}
