import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:refeco/features/recipe/domain/entities/recipe.dart';
import 'package:refeco/features/recipe/domain/repositories/recipe_repository.dart';
import 'package:refeco/features/recipe/presentation/providers/recipe_providers.dart';

class MockRecipeRepository extends Mock implements RecipeRepository {}

Recipe _makeRecipe(String id, {int cookingTime = 20}) => Recipe(
      id: id,
      name: 'Recipe $id',
      category: '한식',
      createdAt: DateTime(2024),
      cookingTimeMinutes: cookingTime,
    );

void main() {
  late MockRecipeRepository mockRepo;
  late ProviderContainer container;
  late ProviderSubscription<RecipePageState> sub;

  setUp(() {
    mockRepo = MockRecipeRepository();
    container = ProviderContainer(
      overrides: [
        recipeRepositoryProvider.overrideWithValue(mockRepo),
      ],
    );
    // listen()으로 영속 구독 생성:
    //  1) build()를 즉시 실행해 초기 상태 반환
    //  2) auto-dispose 마이크로태스크를 막아 _loadPage 매크로태스크가 안전하게 실행되도록 함
    sub = container.listen(recipePageNotifierProvider, (prev, next) {});

    addTearDown(() async {
      await Future.delayed(Duration.zero); // 대기 중인 매크로태스크 flush
      sub.close();
      container.dispose();
    });
  });

  // ── 로컬 헬퍼 (함수 바디에선 get 키워드 사용 불가)
  RecipePageState pageState() => container.read(recipePageNotifierProvider);
  RecipePageNotifier notifier() =>
      container.read(recipePageNotifierProvider.notifier);

  /// 모든 named 파라미터를 any()로 stub하는 헬퍼
  void stubGetPage(List<Recipe> recipes) {
    when(
      () => mockRepo.getPage(
        pageSize: any(named: 'pageSize'),
        offset: any(named: 'offset'),
        searchQuery: any(named: 'searchQuery'),
        category: any(named: 'category'),
        mealType: any(named: 'mealType'),
      ),
    ).thenAnswer((_) async => recipes);
  }

  /// getPage 총 호출 횟수 검증 헬퍼
  void verifyGetPageCalled(int count) {
    verify(
      () => mockRepo.getPage(
        pageSize: any(named: 'pageSize'),
        offset: any(named: 'offset'),
        searchQuery: any(named: 'searchQuery'),
        category: any(named: 'category'),
        mealType: any(named: 'mealType'),
      ),
    ).called(count);
  }

  group('초기 상태', () {
    test('build() 직후에는 isLoadingMore=true이고 recipes가 비어 있다', () {
      stubGetPage([]);
      // listen()으로 build()가 이미 실행됨. 매크로태스크(_loadPage)는 아직 미실행.
      expect(pageState().isLoadingMore, isTrue);
      expect(pageState().recipes, isEmpty);
    });

    test('첫 페이지 로드 완료 후: recipes 채워지고 isLoadingMore=false', () async {
      stubGetPage([_makeRecipe('r1'), _makeRecipe('r2')]);
      await Future.delayed(Duration.zero); // _loadPage 매크로태스크 완료 대기
      expect(pageState().isLoadingMore, isFalse);
      expect(pageState().recipes.length, 2);
      expect(pageState().nextOffset, 2);
    });

    test('반환 레시피가 pageSize(20)보다 적으면 hasMore=false', () async {
      stubGetPage([_makeRecipe('r1')]);
      await Future.delayed(Duration.zero);
      expect(pageState().hasMore, isFalse);
    });

    test('반환 레시피가 pageSize(20)와 같으면 hasMore=true', () async {
      stubGetPage(List.generate(20, (i) => _makeRecipe('r$i')));
      await Future.delayed(Duration.zero);
      expect(pageState().hasMore, isTrue);
    });
  });

  group('loadMore', () {
    test('hasMore=true이면 다음 페이지를 불러와 기존 목록에 추가한다', () async {
      final firstPage = List.generate(20, (i) => _makeRecipe('r$i'));
      final secondPage = [_makeRecipe('r20'), _makeRecipe('r21')];

      var callCount = 0;
      when(
        () => mockRepo.getPage(
          pageSize: any(named: 'pageSize'),
          offset: any(named: 'offset'),
          searchQuery: any(named: 'searchQuery'),
          category: any(named: 'category'),
          mealType: any(named: 'mealType'),
        ),
      ).thenAnswer((_) async {
        callCount++;
        return callCount == 1 ? firstPage : secondPage;
      });

      await Future.delayed(Duration.zero); // 1페이지 로드 완료

      expect(pageState().hasMore, isTrue);
      expect(pageState().nextOffset, 20);

      await notifier().loadMore(); // 2페이지 로드

      expect(pageState().recipes.length, 22);
      expect(pageState().hasMore, isFalse); // 2 < 20
      expect(pageState().nextOffset, 22);
    });

    test('isLoadingMore=true이면 loadMore를 무시한다', () async {
      stubGetPage([_makeRecipe('r1')]);

      // build() 직후: 매크로태스크 미완료 → isLoadingMore=true
      expect(pageState().isLoadingMore, isTrue);

      // isLoadingMore=true 상태에서 loadMore 호출 → 즉시 반환(무시)
      await notifier().loadMore();

      // 초기 로드 완료 후 검증
      await Future.delayed(Duration.zero);
      verifyGetPageCalled(1); // 초기 로드 1회만
    });

    test('hasMore=false이면 loadMore를 무시한다', () async {
      stubGetPage([_makeRecipe('r1')]); // 1 < 20 → hasMore=false
      await Future.delayed(Duration.zero); // 초기 로드 완료

      expect(pageState().hasMore, isFalse);
      await notifier().loadMore(); // 무시

      verifyGetPageCalled(1); // 초기 로드 1회만
    });
  });

  group('DB 재쿼리 필터 (search / category / mealType)', () {
    setUp(() => stubGetPage([]));

    test('updateSearchFilter: recipes 초기화 후 DB 재쿼리', () async {
      await Future.delayed(Duration.zero); // 초기 로드 완료

      await notifier().updateSearchFilter('김치찌개');

      expect(pageState().searchQuery, '김치찌개');
      expect(pageState().recipes, isEmpty);
      expect(pageState().nextOffset, 0);
      verifyGetPageCalled(2); // 초기 + searchFilter 변경
    });

    test('updateCategoryFilter: 카테고리 변경 후 DB 재쿼리', () async {
      await Future.delayed(Duration.zero);

      await notifier().updateCategoryFilter('양식');

      expect(pageState().category, '양식');
      verifyGetPageCalled(2);
    });

    test('updateMealTypeFilter: 식사 유형 변경 후 DB 재쿼리', () async {
      await Future.delayed(Duration.zero);

      await notifier().updateMealTypeFilter('breakfast');

      expect(pageState().mealType, 'breakfast');
      verifyGetPageCalled(2);
    });
  });

  group('메모리 필터 (tags / sortBy) - DB 재쿼리 없음', () {
    test('updateTagsFilter: 상태만 변경되고 DB 재쿼리 없다', () async {
      stubGetPage([_makeRecipe('r1')]);
      await Future.delayed(Duration.zero); // 초기 로드 완료

      notifier().updateTagsFilter(['채식', '저칼로리']);

      expect(pageState().tags, ['채식', '저칼로리']);
      verifyGetPageCalled(1); // 초기 로드 1회만
    });

    test('updateSortBy: 상태만 변경되고 DB 재쿼리 없다', () async {
      stubGetPage([_makeRecipe('r1')]);
      await Future.delayed(Duration.zero);

      notifier().updateSortBy('calories');

      expect(pageState().sortBy, 'calories');
      verifyGetPageCalled(1);
    });
  });

  group('refresh', () {
    test('현재 필터를 유지한 채 첫 페이지부터 재로드한다', () async {
      stubGetPage([_makeRecipe('r1')]);
      await Future.delayed(Duration.zero); // 초기 로드 완료

      notifier().updateTagsFilter(['채식']); // 태그는 메모리 필터

      await notifier().refresh();

      expect(pageState().tags, ['채식']); // 태그 유지
      expect(pageState().nextOffset, 1);
      expect(pageState().isLoadingMore, isFalse);
      verifyGetPageCalled(2); // 초기 + refresh
    });
  });
}
