import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_nutrition_goal.freezed.dart';

/// Domain entity representing a user-defined custom nutrition goal.
///
/// When [isEnabled] is true this value overrides the profile-based automatic
/// goal for the nutrient identified by [nutrientKey].
@freezed
class UserNutritionGoal with _$UserNutritionGoal {
  const factory UserNutritionGoal({
    /// Nutrient identifier (e.g. 'calories', 'sodium', 'protein').
    required String nutrientKey,

    /// The user-chosen target value in the nutrient's native unit.
    required double customGoalValue,

    /// Whether this override is currently active.
    required bool isEnabled,

    /// Timestamp of the last modification.
    required DateTime updatedAt,
  }) = _UserNutritionGoal;
}
