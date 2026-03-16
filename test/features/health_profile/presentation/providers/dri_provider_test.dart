import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/health_profile/domain/entities/health_profile.dart';
import 'package:refeco/features/health_profile/presentation/providers/dri_provider.dart';

// ─────────────────────────────────────────────────────────────────────────────
// 테스트용 최소 DRI 데이터
// ─────────────────────────────────────────────────────────────────────────────

final _fakeDriRaw = <String, dynamic>{
  'source': '테스트용 DRI',
  'year': 2020,
  'ageGroups': [
    {
      'id': '19-29',
      'label': '19-29세',
      'minAge': 19,
      'maxAge': 29,
      'male': {
        'energy_eer_kcal': 2600,
        'protein_rni_g': 65,
        'sodium_cdrr_mg': 2300,
      },
      'female': {
        'energy_eer_kcal': 2000,
        'protein_rni_g': 55,
        'sodium_cdrr_mg': 2300,
      },
    },
    {
      'id': '50-64',
      'label': '50-64세',
      'minAge': 50,
      'maxAge': 64,
      'male': {
        'energy_eer_kcal': 2200,
        'protein_rni_g': 60,
        'sodium_cdrr_mg': 2300,
      },
      'female': {
        'energy_eer_kcal': 1700,
        'protein_rni_g': 50,
        'sodium_cdrr_mg': 2300,
      },
    },
  ],
  'nutrientMeta': {
    'energy_eer_kcal': {
      'label': '에너지',
      'unit': 'kcal',
      'type': 'EER',
      'isMax': false,
    },
    'protein_rni_g': {
      'label': '단백질',
      'unit': 'g',
      'type': 'RNI',
      'isMax': false,
    },
    'sodium_cdrr_mg': {
      'label': '나트륨',
      'unit': 'mg',
      'type': 'CDRR',
      'isMax': true,
    },
  },
  'diseaseAdjustments': {
    'hypertension': {'sodium_cdrr_mg': 1500},
    'kidney_disease': {'protein_max_g_per_kg': 0.6, 'sodium_max_mg': 2000},
  },
};

final _fakeDiseaseGuidelinesRaw = <dynamic>[
  {
    'disease': '심혈관질환',
    'category': '성인질환',
    'content_id': 'cvd-1',
    'summary': '심혈관질환 식이 요약',
    'recommended_foods': ['채소', '과일', '생선'],
    'restricted_foods': ['짠 음식', '포화지방'],
    'key_nutrients': {'sodium': '1500mg 이하'},
    'guidelines': ['나트륨을 하루 1500mg 이하로 섭취하세요.'],
    'raw_tables': [],
  },
  {
    'disease': '당뇨병',
    'category': '성인질환',
    'content_id': 'dm-1',
    'summary': '당뇨병 식이 요약',
    'recommended_foods': ['현미', '채소'],
    'restricted_foods': ['설탕', '과자'],
    'key_nutrients': {'carbohydrate': '300g 이하'},
    'guidelines': ['혈당 조절을 위해 정제 탄수화물을 줄이세요.'],
    'raw_tables': [],
  },
  {
    'disease': '신장질환',
    'category': '성인질환',
    'content_id': 'kidney-1',
    'summary': '신장질환 식이 요약',
    'recommended_foods': ['저단백 식품'],
    'restricted_foods': ['고단백 식품', '칼륨 많은 식품'],
    'key_nutrients': {'protein': '50g 이하'},
    'guidelines': ['단백질 섭취를 제한하세요.'],
    'raw_tables': [],
  },
];

// ─────────────────────────────────────────────────────────────────────────────
// 헬퍼: ProviderContainer with overrides
// ─────────────────────────────────────────────────────────────────────────────

ProviderContainer makeContainer() {
  return ProviderContainer(
    overrides: [
      driRawDataProvider.overrideWith((_) async => _fakeDriRaw),
      diseaseGuidelinesRawProvider
          .overrideWith((_) async => _fakeDiseaseGuidelinesRaw),
    ],
  );
}

HealthProfile makeProfile({
  int age = 25,
  String gender = 'male',
  List<String> healthConditions = const [],
}) {
  return HealthProfile(
    id: 'test-id',
    name: '테스트',
    age: age,
    gender: gender,
    healthConditions: healthConditions,
    updatedAt: DateTime(2026, 1, 1),
  );
}

// ─────────────────────────────────────────────────────────────────────────────
// 테스트
// ─────────────────────────────────────────────────────────────────────────────

void main() {
  group('personalizedDriProvider', () {
    test('19-29세 남성 → 올바른 연령 그룹 라벨 반환', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container
          .read(personalizedDriProvider(makeProfile(age: 25)).future);

      expect(result, isNotNull);
      expect(result!.ageGroupLabel, '19-29세');
    });

    test('50세 남성 → 50-64세 그룹 매핑', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container
          .read(personalizedDriProvider(makeProfile(age: 50)).future);

      expect(result, isNotNull);
      expect(result!.ageGroupLabel, '50-64세');
    });

    test('범위 밖 나이(10세) → null 반환', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container
          .read(personalizedDriProvider(makeProfile(age: 10)).future);

      expect(result, isNull);
    });

    test('남성 에너지 목표값 = 2600 kcal', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container
          .read(personalizedDriProvider(makeProfile(age: 25, gender: 'male')).future);

      final energyGoal = result!.goals.firstWhere((g) => g.key == 'energy_eer_kcal');
      expect(energyGoal.value, 2600.0);
      expect(energyGoal.unit, 'kcal');
      expect(energyGoal.type, 'EER');
    });

    test('여성 에너지 목표값 = 2000 kcal', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          personalizedDriProvider(makeProfile(age: 25, gender: 'female')).future);

      final energyGoal = result!.goals.firstWhere((g) => g.key == 'energy_eer_kcal');
      expect(energyGoal.value, 2000.0);
    });

    test('unknown gender는 male 데이터 사용', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          personalizedDriProvider(makeProfile(age: 25, gender: 'unknown')).future);

      final proteinGoal = result!.goals.firstWhere((g) => g.key == 'protein_rni_g');
      expect(proteinGoal.value, 65.0); // male 값
    });

    test('나트륨은 isMax=true', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container
          .read(personalizedDriProvider(makeProfile(age: 25)).future);

      final sodiumGoal = result!.goals.firstWhere((g) => g.key == 'sodium_cdrr_mg');
      expect(sodiumGoal.isMax, isTrue);
    });

    test('에너지·단백질은 isMax=false', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container
          .read(personalizedDriProvider(makeProfile(age: 25)).future);

      final energyGoal = result!.goals.firstWhere((g) => g.key == 'energy_eer_kcal');
      final proteinGoal = result!.goals.firstWhere((g) => g.key == 'protein_rni_g');
      expect(energyGoal.isMax, isFalse);
      expect(proteinGoal.isMax, isFalse);
    });

    test('hypertension 조정사항 포함', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          personalizedDriProvider(
              makeProfile(age: 25, healthConditions: ['hypertension'])).future);

      // diseaseAdjustments는 deprecated → diseaseNotes로 확인
      expect(
        result!.diseaseNotes.any((n) => n.conditionKey == 'hypertension'),
        isTrue,
      );
    });

    test('건강 상태 없으면 diseaseAdjustments 비어있음', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container
          .read(personalizedDriProvider(makeProfile(age: 25)).future);

      expect(result!.diseaseNotes, isEmpty);
    });

    test('매핑되지 않은 건강 상태는 조정사항에 미포함', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          personalizedDriProvider(
              makeProfile(age: 25, healthConditions: ['anemia'])).future);

      // anemia는 _fakeDriRaw.diseaseAdjustments에 없음
      expect(result!.diseaseNotes, isEmpty);
    });

    test('복수 건강 상태 → 각각 조정사항 수집', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          personalizedDriProvider(
              makeProfile(age: 25,
                  healthConditions: ['hypertension', 'kidney_disease'])).future);

      expect(
        result!.diseaseNotes.any((n) => n.conditionKey == 'hypertension'),
        isTrue,
      );
      expect(
        result.diseaseNotes.any((n) => n.conditionKey == 'kidney_disease'),
        isTrue,
      );
    });
  });

  group('diseaseGuidelinesForProfileProvider', () {
    test('건강 상태 없으면 빈 목록 반환', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(makeProfile()).future);

      expect(result, isEmpty);
    });

    test('hypertension → 심혈관질환 가이드라인 반환', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(healthConditions: ['hypertension'])).future);

      expect(result.length, 1);
      expect(result.first['disease'], '심혈관질환');
    });

    test('hyperlipidemia도 → 심혈관질환 매핑', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(healthConditions: ['hyperlipidemia'])).future);

      expect(result.length, 1);
      expect(result.first['disease'], '심혈관질환');
    });

    test('diabetes → 당뇨병 가이드라인 반환', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(healthConditions: ['diabetes'])).future);

      expect(result.length, 1);
      expect(result.first['disease'], '당뇨병');
    });

    test('kidney_disease → 신장질환 가이드라인 반환', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(healthConditions: ['kidney_disease'])).future);

      expect(result.length, 1);
      expect(result.first['disease'], '신장질환');
    });

    test('hypertension + diabetes → 두 가이드라인 반환', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(
                  healthConditions: ['hypertension', 'diabetes'])).future);

      expect(result.length, 2);
      final diseases = result.map((g) => g['disease'] as String).toSet();
      expect(diseases.contains('심혈관질환'), isTrue);
      expect(diseases.contains('당뇨병'), isTrue);
    });

    test('hypertension + hyperlipidemia → 심혈관질환 중복 없이 1개', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(
                  healthConditions: ['hypertension', 'hyperlipidemia'])).future);

      // 두 조건 모두 '심혈관질환'으로 매핑되지만 Set으로 중복 제거됨
      expect(result.length, 1);
      expect(result.first['disease'], '심혈관질환');
    });

    test('매핑 없는 건강 상태(unknown_condition)는 무시', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(healthConditions: ['unknown_condition'])).future);

      expect(result, isEmpty);
    });

    test('권장 식품 목록 포함 확인', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(healthConditions: ['hypertension'])).future);

      final recommended = result.first['recommended_foods'] as List<dynamic>;
      expect(recommended, contains('채소'));
      expect(recommended, contains('생선'));
    });

    test('제한 식품 목록 포함 확인', () async {
      final container = makeContainer();
      addTearDown(container.dispose);

      final result = await container.read(
          diseaseGuidelinesForProfileProvider(
              makeProfile(healthConditions: ['hypertension'])).future);

      final restricted = result.first['restricted_foods'] as List<dynamic>;
      expect(restricted, contains('짠 음식'));
    });
  });
}
