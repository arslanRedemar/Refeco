/// Represents how a nutrient's actual intake compares to the goal.
///
/// Statuses are ordered from lowest to highest relative intake. The special
/// [diseaseCritical] status is applied when a disease-specific danger
/// threshold is crossed, regardless of the regular ratio.
enum NutrientStatus {
  /// Actual intake is below 50 % of the goal — dangerously low.
  criticalLow,

  /// Actual intake is 50 %–80 % of the goal — somewhat low.
  insufficient,

  /// Actual intake is 80 %–120 % of the goal — within the healthy range.
  appropriate,

  /// Actual intake is 120 %–150 % of the goal — slightly over.
  slightExcess,

  /// Actual intake is above 150 % of the goal — well over the goal.
  excessive,

  /// A disease-specific danger threshold has been crossed.
  /// Overlaid on top of the regular ratio status.
  diseaseCritical,
}

/// Human-readable Korean label for each [NutrientStatus].
extension NutrientStatusLabel on NutrientStatus {
  String get label {
    switch (this) {
      case NutrientStatus.criticalLow:
        return '매우 부족';
      case NutrientStatus.insufficient:
        return '부족';
      case NutrientStatus.appropriate:
        return '적절';
      case NutrientStatus.slightExcess:
        return '조금 과함';
      case NutrientStatus.excessive:
        return '과함';
      case NutrientStatus.diseaseCritical:
        return '위험';
    }
  }

  /// Full Korean sentence used in detail views.
  String get sentence {
    switch (this) {
      case NutrientStatus.criticalLow:
        return '매우 부족합니다';
      case NutrientStatus.insufficient:
        return '부족하네요';
      case NutrientStatus.appropriate:
        return '적절합니다';
      case NutrientStatus.slightExcess:
        return '조금 과하네요';
      case NutrientStatus.excessive:
        return '과하네요';
      case NutrientStatus.diseaseCritical:
        return '위험 수준입니다';
    }
  }
}
