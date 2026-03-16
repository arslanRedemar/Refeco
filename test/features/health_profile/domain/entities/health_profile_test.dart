import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/health_profile/domain/entities/health_profile.dart';

void main() {
  HealthProfile makeProfile({double? weightKg, double? heightCm, String activityLevel = 'moderate'}) {
    return HealthProfile(
      id: 'p-1',
      name: '테스트 유저',
      weightKg: weightKg,
      heightCm: heightCm,
      activityLevel: activityLevel,
      updatedAt: DateTime(2024, 1, 1),
    );
  }

  group('HealthProfile.bmi', () {
    test('몸무게·키 모두 없으면 null', () {
      expect(makeProfile().bmi, isNull);
    });

    test('키만 없으면 null', () {
      expect(makeProfile(weightKg: 70).bmi, isNull);
    });

    test('몸무게만 없으면 null', () {
      expect(makeProfile(heightCm: 170).bmi, isNull);
    });

    test('키가 0이면 null', () {
      expect(makeProfile(weightKg: 70, heightCm: 0).bmi, isNull);
    });

    test('70kg / 170cm → 약 24.22', () {
      final bmi = makeProfile(weightKg: 70, heightCm: 170).bmi;
      expect(bmi, isNotNull);
      expect(bmi!, closeTo(24.22, 0.01));
    });

    test('90kg / 180cm → 약 27.78', () {
      final bmi = makeProfile(weightKg: 90, heightCm: 180).bmi;
      expect(bmi!, closeTo(27.78, 0.01));
    });
  });

  group('HealthProfile.activityLevelLabel', () {
    test('sedentary → 비활동적', () {
      expect(makeProfile(activityLevel: 'sedentary').activityLevelLabel, '비활동적');
    });

    test('light → 가벼운 활동', () {
      expect(makeProfile(activityLevel: 'light').activityLevelLabel, '가벼운 활동');
    });

    test('moderate → 보통 활동', () {
      expect(makeProfile(activityLevel: 'moderate').activityLevelLabel, '보통 활동');
    });

    test('active → 활발한 활동', () {
      expect(makeProfile(activityLevel: 'active').activityLevelLabel, '활발한 활동');
    });

    test('very_active → 매우 활발', () {
      expect(makeProfile(activityLevel: 'very_active').activityLevelLabel, '매우 활발');
    });

    test('알 수 없는 값은 원본 반환', () {
      expect(makeProfile(activityLevel: 'unknown_level').activityLevelLabel, 'unknown_level');
    });
  });
}
