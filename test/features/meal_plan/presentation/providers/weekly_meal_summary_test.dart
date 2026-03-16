import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/meal_plan/presentation/providers/meal_plan_providers.dart';

void main() {
  group('WeeklyMealSummary', () {
    test('0일 이행 시 daysWithMeals=0, dailyStatus 전부 false', () {
      const summary = WeeklyMealSummary(
        daysWithMeals: 0,
        totalDays: 7,
        dailyStatus: [false, false, false, false, false, false, false],
      );

      expect(summary.daysWithMeals, 0);
      expect(summary.totalDays, 7);
      expect(summary.dailyStatus.every((s) => !s), isTrue);
    });

    test('7일 이행 시 daysWithMeals=7, dailyStatus 전부 true', () {
      const summary = WeeklyMealSummary(
        daysWithMeals: 7,
        totalDays: 7,
        dailyStatus: [true, true, true, true, true, true, true],
      );

      expect(summary.daysWithMeals, 7);
      expect(summary.dailyStatus.every((s) => s), isTrue);
    });

    test('3일 이행 시 daysWithMeals=3', () {
      const summary = WeeklyMealSummary(
        daysWithMeals: 3,
        totalDays: 7,
        dailyStatus: [true, false, true, false, true, false, false],
      );

      expect(summary.daysWithMeals, 3);
      expect(summary.dailyStatus.where((s) => s).length, 3);
    });

    test('dailyStatus는 항상 7개 요소', () {
      const summary = WeeklyMealSummary(
        daysWithMeals: 2,
        totalDays: 7,
        dailyStatus: [true, true, false, false, false, false, false],
      );

      expect(summary.dailyStatus.length, 7);
    });

    test('totalDays는 7 고정', () {
      const summary = WeeklyMealSummary(
        daysWithMeals: 0,
        totalDays: 7,
        dailyStatus: [false, false, false, false, false, false, false],
      );

      expect(summary.totalDays, 7);
    });

    test('월(인덱스0)만 이행', () {
      const summary = WeeklyMealSummary(
        daysWithMeals: 1,
        totalDays: 7,
        dailyStatus: [true, false, false, false, false, false, false],
      );

      expect(summary.dailyStatus[0], isTrue);
      for (var i = 1; i < 7; i++) {
        expect(summary.dailyStatus[i], isFalse);
      }
    });

    test('일(인덱스6)만 이행', () {
      const summary = WeeklyMealSummary(
        daysWithMeals: 1,
        totalDays: 7,
        dailyStatus: [false, false, false, false, false, false, true],
      );

      expect(summary.dailyStatus[6], isTrue);
      for (var i = 0; i < 6; i++) {
        expect(summary.dailyStatus[i], isFalse);
      }
    });
  });
}
