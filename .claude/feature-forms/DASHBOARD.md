# 기능 요구사항 폼 — 대시보드

---

## 기능명
대시보드 (Dashboard)

## 기능 설명
앱의 메인 홈 화면. 냉장고 재료 수, 레시피 수, 유통기한 임박/만료 재료, 오늘의 영양 현황, 이번 주 식단 이행률을 한눈에 확인하고,
주요 기능으로 빠르게 이동할 수 있는 쇼트컷을 제공한다.
직접 데이터를 생성·수정하지 않는 **읽기 전용** 집계 화면이다.

---

## 데이터 소스

| 데이터 | 프로바이더 | 설명 |
|--------|-----------|------|
| 냉장고 재료 수 | `fridgeItemsProvider` | 전체 FridgeItem 스트림 |
| 레시피 수 | `recipesProvider` | 전체 Recipe 스트림 |
| 유통기한 임박 재료 | `expiringItemsProvider` | 3일 이내 유통기한 재료 |
| 오늘의 영양 | `todayNutritionProvider` | 오늘 식단 레시피 영양소 합산 |
| 만료된 재료 | `expiredItemsProvider` | `fridgeItemsProvider` 스트림에서 `isExpired` 필터링 (client-side) |
| 이번 주 식단 요약 | `weeklyMealSummaryProvider` | `mealPlansProvider`에서 이번 주(월~일) 식사 기록 집계 |
| 이번 주 식단 상세 | `mealPlansProvider` | 요일별 끼니(아침/점심/저녁) 레시피 정보 추출 |
| 건강 프로필 | `activeHealthProfileProvider` | 질환 기반 영양소 우선순위 알고리즘에 사용 |

---

## 도메인 모델

### WeeklyMealSummary
```dart
class WeeklyMealSummary {
  final int daysWithMeals;    // 이번 주 식사 기록이 있는 날 수 (0~7)
  final int totalDays;        // 7
  final List<bool> dailyStatus; // 인덱스 0=월 ~ 6=일
}
```
- `meal_plan_providers.dart`에 정의 (도메인 엔티티 아님, presentation 레이어 모델)
- `weeklyMealSummaryProvider` — `@riverpod` 동기 프로바이더, `mealPlansProvider` watch 기반

### DashboardNutrientItem (신규)
```dart
class DashboardNutrientItem {
  final String key;             // 영양소 키 (calories, sodium, sugar 등)
  final String label;           // 표시 라벨
  final double actual;          // 오늘 섭취량
  final double goal;            // 일일 권장량
  final String unit;            // 단위 (kcal, g, mg)
  final bool isHighlighted;     // 건강 상태 기반 강조 여부
  final NutrientPriority priority; // high / normal / low
  final String? conditionLabel; // 강조 이유 질환명 (예: '고혈압', '당뇨') — high 우선순위일 때만 non-null
}

enum NutrientPriority { high, normal, low }
```

---

## 질환별 영양소 우선순위 알고리즘

건강 프로필의 `healthConditions`를 기반으로 오늘의 영양 섹션에 표시할 영양소와 강조 여부를 결정한다.

| 질환 코드 | 우선 표시 영양소 (high) |
|----------|----------------------|
| `hypertension` (고혈압) | 나트륨, 칼륨 |
| `diabetes` (당뇨) | 당류, 탄수화물 |
| `hyperlipidemia` (고지혈증) | 포화지방, 지방 |
| `kidney_disease` (신장질환) | 칼륨, 나트륨, 단백질 |
| `anemia` (빈혈) | 철분, 비타민C |

**표시 우선순위 정렬 규칙:**
1. `high` — 질환 관련 영양소 (빨간 테두리 또는 강조 색상으로 표시)
2. `normal` — 기본 표시 영양소 (칼로리, 탄수화물, 단백질, 지방)
3. `low` — 나머지 (나트륨, 칼슘, 철분 등 — 질환 미해당 시)

**건강 프로필 없을 때**: 기본 4가지 (칼로리·탄수화물·단백질·지방)만 표시.

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | - | 해당 없음 (집계 화면) |
| READ | 요약 카드 (냉장고) | 보유 재료 총 개수 표시 |
| READ | 요약 카드 (레시피) | 전체 레시피 총 개수 표시 |
| READ | AppBar 만료 배지 | 만료된 재료 수를 빨간 뱃지로 표시, 경고 아이콘 탭 시 `/fridge` 이동 |
| READ | 주간 식단 요약 카드 | 월~일 요일별 식단 이행 도트 + 달성 일수 표시 |
| READ | 주간 식단 요일 탭 | 요일 탭 선택 시 해당 요일의 아침·점심·저녁 레시피 미리보기 표시 |
| READ | 유통기한 임박 카드 섹션 | 3일 이내 재료명·날짜 표시 (Card Embedded) |
| READ | 오늘의 영양 카드 | 질환 기반 우선순위 영양소 + 기본 영양소 프로그레스바 |
| READ | 최근 레시피 목록 | 최근 추가된 레시피 3개 표시 |
| UPDATE | - | 해당 없음 |
| DELETE | - | 해당 없음 |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| AppBar 제목 | `ReFeco` | ✅ 수정 가능 |
| AppBar 만료 배지 툴팁 | `만료된 재료 확인` | ✅ 수정 가능 |
| 요약 카드 - 냉장고 단위 | `개 재료` | ✅ 수정 가능 |
| 요약 카드 - 냉장고 타이틀 | `냉장고` | ✅ 수정 가능 |
| 요약 카드 - 레시피 단위 | `개` | ✅ 수정 가능 |
| 요약 카드 - 레시피 타이틀 | `레시피` | ✅ 수정 가능 |
| 데이터 없음 시 값 표시 | `-` | ✅ 수정 가능 |
| 주간 식단 섹션 제목 | `이번 주 식단` | ✅ 수정 가능 |
| 주간 식단 달성 수치 | `{daysWithMeals}/{totalDays}일` | ✅ 수정 가능 |
| 요일 레이블 | `월 화 수 목 금 토 일` | ✅ 수정 가능 |
| 주간 식단 끼니 - 기록 있음 | `{레시피명}` (말줄임 처리) | ✅ 수정 가능 |
| 주간 식단 끼니 - 기록 없음 | `-` | ✅ 수정 가능 |
| 주간 식단 끼니 라벨 - 아침 | `아침` | ✅ 수정 가능 |
| 주간 식단 끼니 라벨 - 점심 | `점심` | ✅ 수정 가능 |
| 주간 식단 끼니 라벨 - 저녁 | `저녁` | ✅ 수정 가능 |
| 유통기한 임박 섹션 제목 | `유통기한 임박 ({count})` | ✅ 수정 가능 |
| 전체보기 버튼 | `전체보기` | ✅ 수정 가능 |
| 오늘의 영양 섹션 제목 | `오늘의 영양` | ✅ 수정 가능 |
| 상세보기 버튼 | `상세보기` | ✅ 수정 가능 |
| 영양 데이터 없음 | `오늘 기록된 식사가 없습니다.` | ✅ 수정 가능 |
| 칼로리 목표 표시 | `/ {dailyCalories} kcal` | ✅ 수정 가능 |
| 영양소 강조 라벨 | `⚠ {질환명} 관련` | ✅ 수정 가능 |
| 빠른 액션 섹션 제목 | `빠른 액션` | ✅ 수정 가능 |
| 빠른 액션 - 재료 추가 | `재료 추가` | ✅ 수정 가능 |
| 빠른 액션 - 레시피 추천 | `레시피 추천` | ✅ 수정 가능 |
| 빠른 액션 - 플랜 생성 | `플랜 생성` | ✅ 수정 가능 |
| 최근 레시피 섹션 제목 | `최근 레시피` | ✅ 수정 가능 |

---

## 화면 구성

### AppBar
- 제목: `ReFeco`
- 만료 재료가 1개 이상이면 우측에 `Icons.warning_amber_rounded` + 빨간 `Badge.count` 표시
- 배지 탭 시 `/fridge`로 이동
- `Icons.shopping_cart_outlined` 아이콘 탭 시 `/shopping` (push)
- `Icons.account_balance_wallet_outlined` 아이콘 탭 시 `/budget` (push)
- `Icons.account_circle_outlined` 아이콘 탭 시 `/settings/profile` (push)

### 1. 요약 카드 행 (반응형 수정)
- **레이아웃**: `Row` + `Expanded`로 양쪽 카드가 동등하게 공간을 차지
  - 좁은 화면에서도 찌그러지지 않도록 `Expanded` + 최소 높이(`minHeight`) 지정
  - 빈 공간 없이 `mainAxisAlignment: MainAxisAlignment.spaceEvenly` 또는 `Expanded` 사용
- 냉장고 카드 (`AppColors.primary`) → `/fridge` 이동
  - 유통기한 임박 재료가 있으면 카드 우측 상단에 `AppColors.accent` 뱃지
- 레시피 카드 (`AppColors.accent`) → `/recipes` 이동
- 카드 내부: 큰 숫자(굵은 폰트) + 단위 텍스트 + 타이틀 아이콘

### 2. 주간 식단 요약 카드 (`_WeeklySummaryCard`) — 개선
- **상단 행**: 요일 레이블(월~일) + 도트 (기존 유지)
  - 이행: `AppColors.primary` 채워진 원 + 체크 아이콘
  - 미이행: `AppColors.surface` 테두리만
  - 오늘 요일: 테두리 강조 (`borderWidth: 2.5`)
  - `AnimatedContainer`로 상태 전환 애니메이션 적용
- **요일 탭 선택 기능** (신규):
  - 요일 도트 탭 시 해당 요일이 `_selectedDay`로 선택됨
  - 카드 하단 영역에 선택된 요일의 끼니별(아침·점심·저녁) 레시피 정보 펼쳐짐
  - 각 끼니 행: `[아침/점심/저녁]  레시피명` or `[아침/점심/저녁]  -`
  - 기록된 식단이 없는 끼니는 `-`로 표시
  - 선택 해제(같은 요일 재탭): 하단 영역 접힘
  - 기본 선택: 오늘 요일 자동 선택
- 우측 상단에 `{daysWithMeals}/{totalDays}일` 달성 수치

### 3. 유통기한 임박 섹션 — 카드 Embedded (수정)
- **전체 섹션을 `Card`로 감싸기** (기존: 배경색만 다른 `Container`)
  - `Card( elevation: 1, child: Padding(...) )` 구조
  - 내부: 섹션 헤더(제목 + 전체보기 버튼) + 가로 스크롤 재료 칩 목록
- 재료 칩: 재료명 + 월/일 표시 (`Chip` 또는 소형 `Card`)
- 임박 재료가 없을 때: 섹션 자체 숨김 (기존 유지)
- `전체보기` → `/fridge`

### 4. 오늘의 영양 카드 — 영양소 디테일 개선 (수정)
- **기본 표시**: 칼로리 수치 + LinearProgressIndicator (기존 유지)
- **영양소 목록**: 질환 기반 우선순위 알고리즘 적용
  - `high` 영양소: 강조 색상 + `⚠` 아이콘 + 질환명 라벨 표시
  - `normal` 영양소: 기본 스타일 (칼로리·탄수화물·단백질·지방)
  - `low` 영양소: 기본 스타일, 접기/펼치기 가능 (선택)
  - 각 행: 영양소명 + 프로그레스바 + `{actual} / {goal} {unit}`
- 건강 프로필 없을 때: 기본 4가지만 표시 (기존과 동일)
- `상세보기` → `/nutrition`

### 5. 빠른 액션 버튼 행
| 액션 | 이동 경로 |
|------|----------|
| 재료 추가 | `/fridge/add` (push) |
| 레시피 추천 | `/recipes/recommend` (push) |
| 플랜 생성 | `/meal-plan/generate` (push) |

### 6. 최근 레시피 섹션 (레시피 있을 때만 표시)
- 최근 추가된 레시피 3개 (`recipes.take(3)`)
- 레시피명 · 카테고리 · 끼니타입 · 조리시간 표시
- `전체보기` → `/recipes`
- 개별 탭 시 `/recipes/{id}` (push)

---

## 새로고침

- Pull-to-Refresh(RefreshIndicator) 구현
- 새로고침 시 5개 프로바이더 모두 invalidate:
  - `fridgeItemsProvider`
  - `expiringItemsProvider`
  - `expiredItemsProvider`
  - `recipesProvider`
  - `todayNutritionProvider`
- `weeklyMealSummaryProvider`는 `mealPlansProvider` 파생이므로 자동 갱신
- `activeHealthProfileProvider`는 변경 없을 시 캐시 유지

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| DashboardScreen | `/` (초기 화면) | 앱 홈 대시보드 |

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 초기 | 요약 카드, 유통기한 임박 섹션, 빠른 액션 버튼 행 |
| 1차 | 오늘의 영양 카드 (칼로리 + 탄수화물·단백질·지방 미니 표시) |
| 1차 | 최근 레시피 섹션 추가 |
| 2차 | 주간 식단 요약 카드 (`_WeeklySummaryCard` + `weeklyMealSummaryProvider`) |
| 2차 | AppBar 만료 재료 배지 (`expiredItemsProvider`) |
| 2026-02-18 | `_WeeklySummaryCard` — 요일 탭 기능 추가: 도트 탭 시 `_selectedDay` 전환, 해당 요일 끼니별(아침·점심·저녁) 레시피 목록 `AnimatedSwitcher`로 펼침 |
| 2026-02-18 | 오늘의 영양 카드 — 12종 영양소 전체 표시 + `_conditionNutrientMap` 기반 질환별 우선순위 알고리즘 (`high`/`normal`/`low`) + 경고 아이콘 + 질환명 배지 |
| 2026-02-18 | 유통기한 임박 섹션 — `_ExpiringItemsCard` + `_ExpiringChip` 위젯으로 Card Embedded 형식 변경 (`ListView.separated`) |
| 2026-02-18 | 요약 카드 행 — `_SummaryCardRow` 위젯 분리 + `IntrinsicHeight`로 동일 높이 유지 |
| 2026-02-21 | **[폼 동기화]** `DashboardNutrientItem`에 `conditionLabel` 필드 추가 확인. AppBar에 구매목록(`shopping_cart`) / 예산(`wallet`) / 계정(`account_circle`) 아이콘 3개 추가 내용 반영. |

---

## 미구현 / 개선 필요 사항

- [x] 오늘의 영양 — 칼로리 외 주요 영양소(단백질·탄수화물·지방) 미니 표시
- [x] 주간 요약 카드 (이번 주 식단 이행률)
- [x] 최근 추가된 레시피 표시
- [x] 알림 뱃지 (유통기한 만료 재료 수)
- [x] 주간 식단 카드 — 요일 탭 선택 시 끼니별(아침·점심·저녁) 레시피 미리보기 표시
- [x] 오늘의 영양 — 질환 기반 영양소 우선순위 알고리즘 + 전체 영양소 표시
- [x] 유통기한 임박 섹션 Card Embedded 처리
- [x] 요약 카드 행 반응형 레이아웃 수정 (Expanded + 빈 공간 제거)
- [ ] 위젯 순서 사용자 커스터마이징 (`shared_preferences` 추가 필요, 별도 작업)
