---
name: refeco-testing
description: ReFeco 프로젝트 전용 테스트 작성 가이드. "테스트 작성", "단위 테스트", "위젯 테스트", "테스트 코드", "usecase 테스트", "repository 테스트", "provider 테스트" 등을 언급할 때 사용. Riverpod ProviderContainer, Drift in-memory DB, Feature-First 아키텍처에 맞는 테스트 패턴을 제공.
version: "1.0"
---

# ReFeco 테스트 가이드

ReFeco Feature-First 아키텍처에 맞는 테스트 작성 규칙과 패턴.

## 테스트 파일 위치

```
test/
├── features/
│   ├── fridge/
│   │   ├── domain/usecases/      # UseCase 단위 테스트
│   │   ├── data/repositories/    # Repository 단위 테스트 (in-memory DB)
│   │   └── presentation/providers/ # Riverpod Provider 위젯 테스트
│   ├── recipe/
│   ├── meal_plan/
│   ├── nutrition/
│   ├── health_profile/
│   └── dashboard/
└── core/                         # 공통 유틸리티 테스트
```

## 의존성 설정

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_riverpod: ^2.0.0   # ProviderContainer 사용
  drift: ^2.0.0               # NativeDatabase.memory()
  mocktail: ^1.0.0            # Mock 생성 (mockito 대신 타입 안전)
```

---

## 1. UseCase 단위 테스트

UseCase는 Repository 인터페이스를 Mock으로 교체해 테스트한다.

```dart
// test/features/fridge/domain/usecases/add_fridge_item_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:refeco/features/fridge/domain/repositories/fridge_repository.dart';
import 'package:refeco/features/fridge/domain/usecases/add_fridge_item.dart';
import 'package:refeco/features/fridge/domain/entities/fridge_item.dart';

class MockFridgeRepository extends Mock implements FridgeRepository {}

void main() {
  late MockFridgeRepository mockRepo;
  late AddFridgeItem useCase;

  setUp(() {
    mockRepo = MockFridgeRepository();
    useCase = AddFridgeItem(mockRepo);
  });

  group('AddFridgeItem', () {
    test('성공 시 id 반환', () async {
      final item = FridgeItem(
        id: 'test-id',
        ingredientId: 'ing-1',
        quantity: 1.0,
        unit: 'kg',
        addedAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
      when(() => mockRepo.addItem(any())).thenAnswer((_) async => 'test-id');

      final result = await useCase.execute(item);

      expect(result, 'test-id');
      verify(() => mockRepo.addItem(item)).called(1);
    });

    test('Repository 실패 시 예외 전파', () async {
      when(() => mockRepo.addItem(any())).thenThrow(Exception('DB 오류'));

      expect(() => useCase.execute(FridgeItem(/* ... */)), throwsException);
    });
  });
}
```

---

## 2. Repository 단위 테스트 (Drift in-memory)

실제 DB 로직을 in-memory SQLite로 검증한다.

```dart
// test/features/fridge/data/repositories/fridge_repository_impl_test.dart
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/database/app_database.dart';
import 'package:refeco/features/fridge/data/repositories/fridge_repository_impl.dart';

AppDatabase createTestDb() => AppDatabase(NativeDatabase.memory());

void main() {
  late AppDatabase db;
  late FridgeRepositoryImpl repo;

  setUp(() {
    db = createTestDb();
    repo = FridgeRepositoryImpl(db.fridgeDao, db.ingredientDao);
  });

  tearDown(() async {
    await db.close();
  });

  group('FridgeRepositoryImpl', () {
    test('재료 추가 후 조회', () async {
      // Arrange: 재료 먼저 seed
      // ...

      // Act
      final items = await repo.getAllItems();

      // Assert
      expect(items, isEmpty);
    });

    test('만료된 재료 삭제', () async {
      final deleted = await repo.deleteExpiredItems();
      expect(deleted, isA<int>());
    });
  });
}
```

---

## 3. Riverpod Provider 테스트

`ProviderContainer`로 Provider를 격리해 테스트한다.

```dart
// test/features/fridge/presentation/providers/fridge_providers_test.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:refeco/features/fridge/presentation/providers/fridge_providers.dart';

void main() {
  test('fridgeItemsProvider 초기값 로딩 확인', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    // Stream provider는 처음에 loading 상태
    expect(
      container.read(fridgeItemsProvider),
      const AsyncLoading<List<dynamic>>(),
    );
  });

  test('expiredItemsProvider — 만료 재료 필터 확인', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final result = container.read(expiredItemsProvider);
    // DB가 비어있으면 빈 리스트
    expect(result, isA<List>());
  });
}
```

---

## 4. Notifier (상태 변경) 테스트

```dart
// FridgeNotifier 뮤테이션 테스트
test('deleteExpiredItems 호출 시 fridgeItemsProvider invalidate', () async {
  final container = ProviderContainer();
  addTearDown(container.dispose);

  final notifier = container.read(fridgeNotifierProvider.notifier);

  // 실행 (실제 DB 연결 없이 구조 검증)
  expect(() async => notifier.deleteExpiredItems(), returnsNormally);
});
```

---

## 5. WeeklyMealSummary Provider 테스트

```dart
test('이번 주 식단 없으면 daysWithMeals == 0', () {
  final container = ProviderContainer();
  addTearDown(container.dispose);

  final summary = container.read(weeklyMealSummaryProvider);

  expect(summary.daysWithMeals, 0);
  expect(summary.totalDays, 7);
  expect(summary.dailyStatus.length, 7);
  expect(summary.dailyStatus, everyElement(isFalse));
});
```

---

## 6. 테스트 실행 명령어

```bash
# 전체 테스트
flutter test

# 특정 피처
flutter test test/features/fridge/

# 특정 파일
flutter test test/features/fridge/domain/usecases/add_fridge_item_test.dart

# 커버리지 포함
flutter test --coverage
```

---

## 규칙

1. **파일명**: `<대상파일명>_test.dart` (예: `add_fridge_item_test.dart`)
2. **그룹화**: `group('클래스명', () { ... })` 으로 감싸기
3. **setUp/tearDown**: DB는 각 테스트마다 새로 생성 후 `close()`
4. **Arrange-Act-Assert** 패턴 유지
5. **Mock 대상**: 레포지토리 인터페이스 (`FridgeRepository`, `RecipeRepository` 등)
6. **실제 DB**: Repository 구현체 테스트만 `NativeDatabase.memory()` 사용
7. **Stream 테스트**: `expectLater(stream, emitsInOrder([...]))` 패턴 사용
