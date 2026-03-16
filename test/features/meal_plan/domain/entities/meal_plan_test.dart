import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/meal_plan/domain/entities/meal_plan.dart';

MealPlan makePlan({
  required DateTime startDate,
  required DateTime endDate,
}) {
  return MealPlan(
    id: 'plan-1',
    name: '테스트 플랜',
    startDate: startDate,
    endDate: endDate,
    createdAt: DateTime(2024, 6, 1),
  );
}

void main() {
  group('MealPlan.durationDays', () {
    test('같은 날이면 1일', () {
      final plan = makePlan(
        startDate: DateTime(2024, 6, 10),
        endDate: DateTime(2024, 6, 10),
      );
      expect(plan.durationDays, 1);
    });

    test('7일 플랜', () {
      final plan = makePlan(
        startDate: DateTime(2024, 6, 1),
        endDate: DateTime(2024, 6, 7),
      );
      expect(plan.durationDays, 7);
    });

    test('14일 플랜', () {
      final plan = makePlan(
        startDate: DateTime(2024, 6, 1),
        endDate: DateTime(2024, 6, 14),
      );
      expect(plan.durationDays, 14);
    });

    test('월 경계 걸친 플랜 (6/28 ~ 7/4 = 7일)', () {
      final plan = makePlan(
        startDate: DateTime(2024, 6, 28),
        endDate: DateTime(2024, 7, 4),
      );
      expect(plan.durationDays, 7);
    });

    test('연도 경계 걸친 플랜 (12/30 ~ 1/2 = 4일)', () {
      final plan = makePlan(
        startDate: DateTime(2024, 12, 30),
        endDate: DateTime(2025, 1, 2),
      );
      expect(plan.durationDays, 4);
    });
  });
}
