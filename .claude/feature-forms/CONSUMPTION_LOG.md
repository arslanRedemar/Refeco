# 기능명: CONSUMPTION_LOG — 섭취 기록 & 이중 영양 리포트

## 기능 설명

식단 플랜 항목 "섭취 완료" 체크 또는 수동 입력으로 실제 섭취 이력을 관리하고,
영양 리포트 화면에 **계획 기반** / **섭취 기록 기반** 두 가지 모드를 제공한다.

- **계획 모드**: 활성 식단 플랜의 일별·주간·월별 예상 영양 합산 (기존 플랜 데이터 활용, UI 개선)
- **섭취 모드**: 실제 기록된 섭취 로그 기반 일별·주간·월별·추이 영양 분석

---

## 기술 스택

- 상태관리: Riverpod (riverpod_annotation + 코드 생성)
- DB: Drift (SQLite) — consumption_logs 테이블 신규, meal_plan_entries 컬럼 추가
- 불변 모델: Freezed
- 차트: fl_chart (LineChart, BarChart, CalendarHeatmap)

---

## 엔티티 (Domain Entities)

### ConsumptionLog

| 필드 | 타입 | 필수 | 설명 |
|------|------|------|------|
| id | String | ✓ | UUID |
| date | DateTime | ✓ | 섭취 날짜 (날짜 기준, 시간 00:00) |
| mealType | String | ✓ | breakfast / lunch / dinner / snack |
| recipeId | String? | | 레시피 ID (수동 기록 시 null 가능) |
| recipeName | String | ✓ | 표시용 음식명 |
| servings | double | ✓ | 섭취 인분 (기본값 1.0) |
| mealPlanEntryId | String? | | 플랜 항목에서 체크 시 연결 ID |
| calories | double | | 스냅샷 칼로리 (kcal) |
| carbohydrates | double | | 탄수화물 (g) |
| protein | double | | 단백질 (g) |
| fat | double | | 지방 (g) |
| fiber | double | | 식이섬유 (g) |
| sugar | double | | 당류 (g) |
| saturatedFat | double | | 포화지방 (g) |
| sodium | double | | 나트륨 (mg) |
| potassium | double | | 칼륨 (mg) |
| calcium | double | | 칼슘 (mg) |
| iron | double | | 철분 (mg) |
| vitaminC | double | | 비타민C (mg) |
| cholesterol | double | | 콜레스테롤 (mg) — v7→v8 추가 |
| transFat | double | | 트랜스지방 (g) — v7→v8 추가 |
| zinc | double | | 아연 (mg) — v7→v8 추가 |
| phosphorus | double | | 인 (mg) — v7→v8 추가 |
| vitaminA | double | | 비타민A (μg RAE) — v7→v8 추가 |
| vitaminD | double | | 비타민D (μg) — v7→v8 추가 |
| folate | double | | 엽산 (μg DFE) — v7→v8 추가 |
| vitaminB12 | double | | 비타민B12 (μg) — v7→v8 추가 |
| loggedAt | DateTime | ✓ | 기록 시간 |

> **설계 결정**: 영양소 값은 기록 당시 레시피 영양 정보를 인분에 맞게 계산해 스냅샷으로 비정규화 저장.
> 레시피 수정 후에도 과거 기록이 변하지 않도록 보장한다.

---

## 데이터 소스 (Database)

### 신규 테이블: consumption_logs

| 컬럼 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | TEXT PK | — | UUID |
| date | INTEGER | — | Unix timestamp (해당 날짜 00:00:00) |
| meal_type | TEXT | — | breakfast/lunch/dinner/snack |
| recipe_id | TEXT? | null | 레시피 FK (nullable) |
| recipe_name | TEXT | — | 표시명 |
| servings | REAL | 1.0 | 인분 수 |
| meal_plan_entry_id | TEXT? | null | 플랜 항목 연결 ID (nullable) |
| calories | REAL | 0.0 | |
| carbohydrates | REAL | 0.0 | |
| protein | REAL | 0.0 | |
| fat | REAL | 0.0 | |
| fiber | REAL | 0.0 | |
| sugar | REAL | 0.0 | |
| saturated_fat | REAL | 0.0 | |
| sodium | REAL | 0.0 | |
| potassium | REAL | 0.0 | |
| calcium | REAL | 0.0 | |
| iron | REAL | 0.0 | |
| vitamin_c | REAL | 0.0 | |
| logged_at | INTEGER | currentDateAndTime | 기록 시간 |

### 기존 테이블 수정: meal_plan_entries

| 추가 컬럼 | 타입 | 기본값 | 설명 |
|----------|------|--------|------|
| is_consumed | INTEGER (bool) | 0 (false) | 섭취 완료 여부 |

### DB 버전

- **schemaVersion**: 6 → 7 (`consumption_logs` 테이블 생성 + `meal_plan_entries.is_consumed` 컬럼 추가)
- **schemaVersion**: 7 → 8 (`consumption_logs`에 8개 영양소 컬럼 추가: cholesterol, transFat, zinc, phosphorus, vitaminA, vitaminD, folate, vitaminB12)
- **현재 schemaVersion**: 13 (app_database.dart 참조)

---

## CRUD 정의

| 구분 | 대상 | 메서드 | 설명 |
|------|------|--------|------|
| CREATE | ConsumptionLog | `logFromPlanEntry(MealPlanEntry, NutritionInfo?)` | 플랜 체크 → 영양 스냅샷 계산 후 로그 생성 + isConsumed=true |
| CREATE | ConsumptionLog | `manualLog(date, mealType, recipeName, servings, NutritionInfo?)` | 수동 섭취 기록 |
| READ | ConsumptionLog | `watchByDate(DateTime)` | 날짜별 섭취 로그 스트림 |
| READ | ConsumptionLog | `watchByDateRange(DateTime, DateTime)` | 기간별 섭취 로그 스트림 |
| READ | NutritionReport | `consumptionNutritionByDate(DateTime)` | 섭취 기반 일별 영양 합산 |
| READ | NutritionReport | `consumptionWeekly` | 이번 주 7일 섭취 영양 배열 |
| READ | NutritionReport | `consumptionMonthly` | 이번 달 날짜별 섭취 영양 배열 |
| READ | Map\<DateTime, double\> | `consumptionCalendar(year, month)` | 월별 날짜→칼로리 맵 (히트맵용) |
| READ | bool | `isMealPlanEntryConsumed(entryId)` | 특정 식사 항목 섭취 완료 여부 |
| UPDATE | ConsumptionLog | `updateServings(id, servings)` | 인분 수정 (영양값 재계산) |
| UPDATE | MealPlanEntry | `toggleConsumed(entryId)` | 섭취 완료/취소 토글 |
| DELETE | ConsumptionLog | `delete(id)` | 로그 삭제 + 연결된 플랜 항목 isConsumed=false 처리 |

---

## 레포지토리 인터페이스 (Domain)

### ConsumptionLogRepository (신규)

```dart
abstract class ConsumptionLogRepository {
  Stream<List<ConsumptionLog>> watchByDate(DateTime date);
  Stream<List<ConsumptionLog>> watchByDateRange(DateTime start, DateTime end);
  Future<List<ConsumptionLog>> getByDateRange(DateTime start, DateTime end);
  Future<void> insert(ConsumptionLog log);
  Future<void> update(ConsumptionLog log);
  Future<void> delete(String id);
  Future<ConsumptionLog?> getByMealPlanEntryId(String mealPlanEntryId);
}
```

### MealPlanRepository (기존 확장)

```dart
// 추가 메서드
Future<void> setConsumed(String entryId, bool isConsumed);
Stream<bool> watchIsConsumed(String entryId);
```

---

## 유스케이스 (Domain Use Cases)

| 유스케이스 | 입력 | 출력 | 설명 |
|----------|------|------|------|
| LogConsumptionFromPlanUseCase | MealPlanEntry, Recipe? | ConsumptionLog | 플랜 체크 → 영양 스냅샷 계산 후 기록 |
| ManualLogConsumptionUseCase | ManualLogParams | ConsumptionLog | 수동 기록 (레시피 선택 or 이름+칼로리) |
| TogglePlanEntryConsumedUseCase | String entryId, bool currentState | void | isConsumed 토글 + 로그 생성/삭제 |
| UpdateConsumptionLogUseCase | String id, double servings | void | 인분 수정 (영양값 servings 비율로 재계산) |
| DeleteConsumptionLogUseCase | String id | void | 로그 삭제 + 연결 플랜 항목 체크 해제 |
| GetConsumptionNutritionByDateUseCase | DateTime date | NutritionReport | 날짜별 섭취 영양 합산 |
| GetConsumptionHistoryUseCase | DateTime start, DateTime end | List\<NutritionReport\> | 기간별 일별 영양 리포트 배열 |
| GetConsumptionCalendarUseCase | int year, int month | Map\<DateTime, double\> | 월별 날짜→칼로리 맵 |

### ManualLogParams

```dart
class ManualLogParams {
  final DateTime date;
  final String mealType;
  final String recipeName;
  final double servings;
  final String? recipeId;           // 레시피 선택 시
  final NutritionInfo? nutritionInfo; // 레시피 or 직접 입력 영양값
}
```

---

## Riverpod 프로바이더 (Presentation)

### 신규 프로바이더

| 프로바이더 | 반환 타입 | 설명 |
|----------|----------|------|
| `consumptionLogRepositoryProvider` | ConsumptionLogRepository | 레포지토리 DI |
| `consumptionLogByDateProvider(date)` | Stream\<List\<ConsumptionLog\>\> | 날짜별 섭취 로그 스트림 |
| `consumptionNutritionByDateProvider(date)` | AsyncValue\<NutritionReport\> | 날짜별 섭취 영양 합산 |
| `consumptionHistoryProvider(days)` | AsyncValue\<List\<NutritionReport\>\> | 최근 N일 섭취 이력 |
| `consumptionWeeklyNutritionProvider` | AsyncValue\<List\<NutritionReport\>\> | 이번 주 7일 섭취 영양 |
| `consumptionMonthlyNutritionProvider` | AsyncValue\<List\<NutritionReport\>\> | 이번 달 섭취 영양 |
| `consumptionCalendarProvider(year, month)` | AsyncValue\<Map\<DateTime, double\>\> | 월별 칼로리 맵 |
| `isMealPlanEntryConsumedProvider(entryId)` | AsyncValue\<bool\> | 특정 항목 체크 여부 |
| `nutritionReportModeProvider` | NutritionReportMode (enum: plan, consumption) | 영양 리포트 현재 모드 |
| `ConsumptionLogNotifier` | AsyncNotifier | 섭취 로그 CRUD 처리 |

### 기존 프로바이더 영향

- `nutritionByDateProvider` — 이름 유지, plan 모드 전용으로 명확화 (변경 없음)
- `nutritionHistoryProvider`, `weeklyAverageNutritionProvider`, `monthlyAverageNutritionProvider` — plan 모드 전용으로 명확화

---

## UI 화면 구성

### 1. NutritionReportScreen (기존 수정)

**상단 모드 토글 추가** (`SegmentedButton<NutritionReportMode>`):

```
[계획]  [섭취]
```

**계획 모드** (기존 오늘/주간/월간 탭 유지, UI 개선):
- 오늘: 날짜 네비게이터 + 3대 영양소 파이차트 + 영양소별 프로그레스바
- 주간: 7일 칼로리 바차트 (플랜 기반) + 주간 평균 영양소 카드
- 월간: 30일 평균 바차트 (플랜 기반) + 월간 요약 카드
- 활성 플랜 없음 안내: `활성 식단 플랜이 없어요\n식단 플랜에서 새 플랜을 만들어보세요`

**섭취 모드** (신규 4탭: 오늘 / 주간 / 월간 / 추이):
- **오늘 탭**:
  - 날짜 네비게이터 (← 날짜 →)
  - 섭취 영양 3대 파이차트
  - 영양소별 프로그레스바 (목표 대비)
  - 섭취 로그 목록 (끼니별 그룹)
  - 기록 없음: `이 날의 섭취 기록이 없어요\n식단 플랜에서 체크하거나 직접 기록해보세요`
  - FAB: `+ 직접 기록`
- **주간 탭**:
  - 이번 주 7일 칼로리 바차트
  - 주간 평균 영양소 요약 카드 (단백질·탄수화물·지방·나트륨)
- **월간 탭**:
  - 달력 히트맵 (날짜셀 = 칼로리 달성률 색상, 0%=회색 → 100%+=녹색)
  - 날짜 셀 탭 → 일별 드릴다운 (해당 날 로그 목록 BottomSheet)
  - 월간 합계 / 평균 요약 카드
- **추이 탭**:
  - 영양소 선택 칩 (칼로리, 단백질, 탄수화물, 지방, 나트륨, 철분 등)
  - 선택 영양소 최근 30일 LineChart + 목표선(점선)

### 2. MealPlanDetailScreen / _DayNutritionSheet (기존 수정)

각 식사 항목(`_SheetMealEntryTile`)에 섭취 완료 버튼 추가:

```
[아침] 닭가슴살 샐러드  350kcal · 1인분  [섭취]  [⋮]
                                        ↓ 체크 후
[아침] 닭가슴살 샐러드  350kcal · 1인분  [✓ 섭취 완료]  [⋮]
```

- 미체크 상태: `섭취` (OutlinedButton, 회색)
- 체크 상태: `✓ 섭취 완료` (FilledButton, 녹색)
- 체크 시: ConsumptionLog 자동 생성 (영양 스냅샷 포함)
- 체크 해제 시: 확인 다이얼로그 → `섭취 완료를 취소할까요? 기록도 함께 삭제됩니다`

### 3. QuickLogBottomSheet (신규)

수동 섭취 기록용 DraggableScrollableSheet:

```
┌────────────────────────────────────────┐
│ 식사 기록하기                    [✕]   │
├────────────────────────────────────────┤
│ 날짜   2월 18일 (화)  [변경]           │
│ 식사   [아침] [점심] [저녁] [간식]      │
│                                        │
│ ── 레시피 검색 ─────────────────────  │
│ [🔍 레시피 이름으로 검색...]            │
│                                        │
│ ── 또는 직접 입력 ──────────────────  │
│ 음식명  [________________________]     │
│ 칼로리  [______] kcal                  │
│                                        │
│ 인분    [−]  1.0  [+]                  │
├────────────────────────────────────────┤
│              [기록 저장]               │
└────────────────────────────────────────┘
```

- 레시피 선택 시: 영양 정보 자동 채움, 음식명 자동 입력
- 직접 입력 시: 칼로리만 필수, 나머지 영양소는 0으로 처리
- 저장 완료 토스트: `섭취가 기록되었습니다`

### 4. ConsumptionLogEditSheet (신규 - 로그 수정용)

섭취 로그 목록에서 롱프레스 or 팝업메뉴:
- `인분 수정` → 인분 입력 다이얼로그 (영양값 자동 재계산)
- `삭제` → 확인: `이 섭취 기록을 삭제할까요?`

---

## 인터페이스 문구

| 구분 | 문구 | 수정 가능 |
|------|------|-----------|
| 모드 토글 계획 | `계획` | 아니오 |
| 모드 토글 섭취 | `섭취` | 아니오 |
| 섭취 완료 버튼 (미체크) | `섭취` | 예 |
| 섭취 완료 버튼 (체크됨) | `✓ 섭취 완료` | 예 |
| 섭취 취소 확인 | `섭취 완료를 취소할까요? 기록도 함께 삭제됩니다` | 예 |
| 직접 기록 FAB | `+ 직접 기록` | 예 |
| 기록 저장 버튼 | `기록 저장` | 아니오 |
| 로그 없음 (오늘 탭) | `이 날의 섭취 기록이 없어요\n식단 플랜에서 체크하거나 직접 기록해보세요` | 예 |
| 기록 추가 완료 토스트 | `섭취가 기록되었습니다` | 예 |
| 기록 삭제 확인 | `이 섭취 기록을 삭제할까요?` | 예 |
| 기록 삭제 완료 토스트 | `섭취 기록이 삭제되었습니다` | 예 |
| 활성 플랜 없음 | `활성 식단 플랜이 없어요\n식단 플랜에서 새 플랜을 만들어보세요` | 예 |
| 해당 날 플랜 없음 | `이 날의 식단이 계획되지 않았어요` | 예 |
| 주간 평균 라벨 | `주간 평균` | 아니오 |
| 월간 합계 라벨 | `월 합계` | 아니오 |
| 달력 뷰 제목 | `{year}년 {month}월` | 아니오 |
| 추이 탭 라벨 | `추이` | 아니오 |
| 수동 기록 시트 제목 | `식사 기록하기` | 아니오 |
| 음식명 placeholder | `음식 이름을 입력하세요` | 예 |
| 레시피 검색 placeholder | `레시피 이름으로 검색...` | 예 |
| 인분 입력 제목 | `인분 수정` | 아니오 |

---

## 새로고침 (Invalidate) 대상

섭취 기록 추가/수정/삭제 시:
- `consumptionLogByDateProvider(date)`
- `consumptionNutritionByDateProvider(date)`
- `consumptionWeeklyNutritionProvider`
- `consumptionMonthlyNutritionProvider`
- `consumptionCalendarProvider(year, month)`
- `consumptionHistoryProvider(days)`
- `isMealPlanEntryConsumedProvider(entryId)` (해당 항목)

플랜 항목 isConsumed 변경 시:
- `isMealPlanEntryConsumedProvider(entryId)`
- 위 섭취 기록 프로바이더 전체

---

## 미구현 / 개선 필요 사항

- [x] `ConsumptionLog` 도메인 엔티티 + Drift 테이블 생성
- [x] `ConsumptionLogRepository` 인터페이스 + 구현체
- [x] 유스케이스 7개 구현 (logFromPlan, manualLog, toggleConsumed, updateServings, delete, getNutritionByDate, getCalendar, getHistory)
- [x] Riverpod 프로바이더 10개 구현
- [x] `NutritionReportScreen` 계획/섭취 모드 SegmentedButton 토글
- [x] 섭취 모드 4탭 (오늘/주간/월간/추이) 구현
- [x] `_DayNutritionSheet`에 섭취 완료 버튼 추가
- [x] `QuickLogBottomSheet` 수동 기록 시트 구현
- [x] 20개 영양소 확장 (ConsumptionLog + ConsumptionLogsTable)
- [ ] 달력 히트맵 위젯 (fl_chart 미지원 → 직접 구현 필요)
- [ ] 섭취 로그에서 즐겨찾기 음식 빠른 접근
- [ ] 영양소별 추이 날짜 범위 커스텀 설정 (기본 30일)
- [ ] 바코드 스캔으로 식품 정보 가져오기
- [ ] 월별 달력에 주간 합계 행 표시
- [ ] 섭취 목표 달성률 알림 (하루 칼로리 80% 달성 시 피드백)
- [ ] 오프라인 식품 DB 연동 (직접 입력 시 영양 정보 자동 조회)

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 2026-02-18 | 초기 설계 — 섭취 기록 + 이중 영양 리포트 모드 기획 |
| 2026-02-21 | **ConsumptionLog 전체 구현 완료** |
| 2026-02-21 | `ConsumptionLogsTable` Drift 테이블 생성 (12개 영양소 컬럼) |
| 2026-02-21 | `ConsumptionLogDao` — watchByDate, watchByDateRange, insert, update, delete, getByMealPlanEntryId, watchMealPlanEntryConsumed |
| 2026-02-21 | `MealPlanEntriesTable`에 `is_consumed` 컬럼 추가, `MealPlanDao`에 `setConsumed`, `watchIsConsumed` 추가 |
| 2026-02-21 | `schemaVersion v6→v7` 마이그레이션 |
| 2026-02-21 | `ConsumptionLog` Freezed 엔티티 구현 (12개 영양소 스냅샷) |
| 2026-02-21 | `ConsumptionLogRepository` 추상 인터페이스 + `ConsumptionLogRepositoryImpl` 구현 |
| 2026-02-21 | 유스케이스 7개 구현: `LogConsumptionFromPlanUseCase`, `ManualLogConsumptionUseCase`, `TogglePlanEntryConsumedUseCase`, `UpdateConsumptionLogUseCase`, `DeleteConsumptionLogUseCase`, `GetConsumptionNutritionByDateUseCase`, `GetConsumptionCalendarUseCase`, `GetConsumptionHistoryUseCase` |
| 2026-02-21 | Riverpod 프로바이더: `consumptionLogRepositoryProvider`, `consumptionLogByDateProvider`, `isMealPlanEntryConsumedProvider`, `consumptionNutritionByDateProvider`, `consumptionHistoryProvider`, `consumptionWeeklyNutritionProvider`, `consumptionMonthlyNutritionProvider`, `consumptionCalendarProvider`, `NutritionReportModeNotifier`, `ConsumptionLogNotifier` |
| 2026-02-21 | `NutritionReportScreen`에 계획/섭취 모드 `SegmentedButton` 토글 추가, 섭취 모드 4탭(오늘/주간/월간/추이) 구현 |
| 2026-02-21 | `_DayNutritionSheet`(`MealPlanDetailScreen`)에 섭취 완료 버튼 추가 — `isMealPlanEntryConsumedProvider` watch, `ConsumptionLogNotifier.togglePlanEntryConsumed` 연동 |
| 2026-02-21 | `QuickLogBottomSheet` 구현 — 레시피 검색 또는 직접 입력 수동 기록, 날짜/식사유형 선택, 인분 조절 |
| 2026-02-21 | **20개 영양소 확장** — `ConsumptionLog`, `ConsumptionLogsTable`에 cholesterol/transFat/zinc/phosphorus/vitaminA/vitaminD/folate/vitaminB12 추가. `schemaVersion v7→v8` 마이그레이션 |
