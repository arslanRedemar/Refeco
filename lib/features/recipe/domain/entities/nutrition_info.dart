import 'package:freezed_annotation/freezed_annotation.dart';

part 'nutrition_info.freezed.dart';

@freezed
class NutritionInfo with _$NutritionInfo {
  const factory NutritionInfo({
    required String id,
    required String recipeId,
    @Default(0.0) double calories,
    @Default(0.0) double carbohydrates,
    @Default(0.0) double protein,
    @Default(0.0) double fat,
    @Default(0.0) double fiber,
    @Default(0.0) double sugar,
    @Default(0.0) double saturatedFat,
    @Default(0.0) double transFat,
    @Default(0.0) double cholesterol,
    @Default(0.0) double sodium,
    @Default(0.0) double potassium,
    @Default(0.0) double calcium,
    @Default(0.0) double iron,
    @Default(0.0) double vitaminA,
    @Default(0.0) double vitaminC,
    @Default(0.0) double vitaminD,
    @Default(0.0) double zinc,
    @Default(0.0) double phosphorus,
    @Default(0.0) double folate,
    @Default(0.0) double vitaminB12,
  }) = _NutritionInfo;
}
