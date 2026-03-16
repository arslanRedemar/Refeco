import 'package:freezed_annotation/freezed_annotation.dart';

part 'ingredient.freezed.dart';

@freezed
class Ingredient with _$Ingredient {
  const factory Ingredient({
    required String id,
    required String name,
    required String category,
    required String unit,
    @Default(0.0) double caloriesPer100g,
    @Default(0.0) double carbohydratesPer100g,
    @Default(0.0) double proteinPer100g,
    @Default(0.0) double fatPer100g,
    @Default(0.0) double fiberPer100g,
    @Default(0.0) double sodiumPer100g,
    // ── 추가 영양소 (ingredients.json nutrition 필드와 매핑) ────────────────
    @Default(0.0) double sugarPer100g,
    @Default(0.0) double saturatedFatPer100g,
    @Default(0.0) double calciumPer100g,
    @Default(0.0) double ironPer100g,
    @Default(0.0) double potassiumPer100g,
    @Default(0.0) double vitaminCPer100g,
    String? imageUrl,
    required DateTime createdAt,
  }) = _Ingredient;
}
