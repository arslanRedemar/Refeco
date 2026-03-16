import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/nutrition/domain/entities/consumption_log.dart';

ConsumptionLog makeLog({String mealType = 'lunch'}) {
  return ConsumptionLog(
    id: 'log-1',
    date: DateTime(2024, 6, 10),
    mealType: mealType,
    recipeName: '테스트',
    loggedAt: DateTime.now(),
  );
}

void main() {
  group('ConsumptionLog.mealTypeLabel', () {
    test('breakfast → 아침', () {
      expect(makeLog(mealType: 'breakfast').mealTypeLabel, '아침');
    });

    test('lunch → 점심', () {
      expect(makeLog(mealType: 'lunch').mealTypeLabel, '점심');
    });

    test('dinner → 저녁', () {
      expect(makeLog(mealType: 'dinner').mealTypeLabel, '저녁');
    });

    test('snack → 간식', () {
      expect(makeLog(mealType: 'snack').mealTypeLabel, '간식');
    });

    test('알 수 없는 mealType → 그대로 반환', () {
      expect(makeLog(mealType: 'brunch').mealTypeLabel, 'brunch');
    });
  });
}
