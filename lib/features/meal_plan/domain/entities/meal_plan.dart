import 'package:freezed_annotation/freezed_annotation.dart';

part 'meal_plan.freezed.dart';

@freezed
class MealPlan with _$MealPlan {
  const factory MealPlan({
    required String id,
    required String name,
    required DateTime startDate,
    required DateTime endDate,
    String? notes,
    @Default(true) bool isActive,
    required DateTime createdAt,
    @Default([]) List<MealPlanEntry> entries,
  }) = _MealPlan;

  const MealPlan._();

  int get durationDays =>
      endDate.difference(startDate).inDays + 1;
}

@freezed
class MealPlanEntry with _$MealPlanEntry {
  const factory MealPlanEntry({
    required String id,
    required String mealPlanId,
    required String recipeId,
    required DateTime date,
    required String mealType,
    @Default(1.0) double servings,
    String? notes,
    // 조인된 레시피 또는 남은음식 이름 캐시
    String? recipeName,
    double? recipeCalories,
    // 끼니 내 역할: 'main', 'side', 'dessert'. null은 주요리로 취급.
    String? dishRole,
    // 남은음식·반찬 항목 ID (nullable). 설정 시 레시피가 아닌 남은음식 entry.
    String? leftoverItemId,
  }) = _MealPlanEntry;

  const MealPlanEntry._();

  /// 남은음식·반찬 entry인지 여부
  bool get isLeftover => leftoverItemId != null;

  /// 이 entry의 실효 칼로리: recipeCalories * servings
  double? get effectiveCalories {
    if (recipeCalories == null) return null;
    return recipeCalories! * servings;
  }

  String get mealTypeLabel {
    switch (mealType) {
      case 'breakfast':
        return '아침';
      case 'lunch':
        return '점심';
      case 'dinner':
        return '저녁';
      case 'snack':
        return '간식';
      default:
        return mealType;
    }
  }

  String get dishRoleLabel {
    switch (dishRole) {
      case 'main':
        return '주요리';
      case 'side':
        return '반찬';
      case 'dessert':
        return '간식';
      default:
        return '';
    }
  }
}
