# 기능 요구사항 폼 — 영양 리포트

---

## 기능명
영양 리포트 (Nutrition)

## 기능 설명
오늘의 식단 플랜에 포함된 레시피들의 영양 정보를 합산해 시각적으로 보여주는 기능.
칼로리, 탄수화물, 단백질, 지방 등 12가지 영양소를 파이차트 및 선형 프로그레스바로 표시하고,
권장 섭취량 대비 달성률을 색상과 상태 문구로 구분한다.

권장량은 성별·나이·체중·활동 수준 기반으로 자동 산출하며, 사용자가 직접 영양소별 목표치를 덮어쓸 수 있다.
건강 프로필의 질환(healthConditions) 항목에 따라 위험 영양소에 대한 경고 메시지를 표시한다.

---

## 데이터 모델

### NutritionReport (계산 결과 — DB 저장 없음, 20개 영양소)
| 필드 | 타입 | 단위 | 설명 |
|------|------|------|------|
| date | DateTime | - | 기준 날짜 |
| calories | double | kcal | 칼로리 |
| carbohydrates | double | g | 탄수화물 |
| protein | double | g | 단백질 |
| fat | double | g | 지방 |
| fiber | double | g | 식이섬유 |
| sugar | double | g | 당류 |
| saturatedFat | double | g | 포화지방 |
| sodium | double | mg | 나트륨 |
| potassium | double | mg | 칼륨 |
| calcium | double | mg | 칼슘 |
| iron | double | mg | 철분 |
| vitaminC | double | mg | 비타민C |
| cholesterol | double | mg | 콜레스테롤 (2026-02-21 추가) |
| transFat | double | g | 트랜스지방 (2026-02-21 추가) |
| zinc | double | mg | 아연 (2026-02-21 추가) |
| phosphorus | double | mg | 인 (2026-02-21 추가) |
| vitaminA | double | μg RAE | 비타민A (2026-02-21 추가) |
| vitaminD | double | μg | 비타민D (2026-02-21 추가) |
| folate | double | μg DFE | 엽산 (2026-02-21 추가) |
| vitaminB12 | double | μg | 비타민B12 (2026-02-21 추가) |

### UserNutritionGoal (DB 저장 — user_nutrition_goals 테이블)
사용자가 직접 설정한 영양소별 목표치. 값이 있으면 자동 계산값보다 우선 적용.

| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| nutrientKey | String (PK) | - | 영양소 키 (calories/sodium 등) |
| customGoalValue | double | - | 사용자 설정 목표값 |
| isEnabled | bool | `true` | 활성화 여부 (false 시 자동 계산값 사용) |
| updatedAt | DateTime | - | 수정일 |

### NutrientStatus (Enum — 표시 전용)
| 값 | 달성률 범위 | 표시 문구 | 색상 |
|----|-----------|-----------|------|
| `critical_low` | < 50% | `매우 부족합니다` | red |
| `insufficient` | 50% ~ 80% | `부족하네요` | orange |
| `appropriate` | 80% ~ 120% | `적절합니다` | green |
| `slight_excess` | 120% ~ 150% | `조금 과하네요` | orange |
| `excessive` | > 150% | `과하네요` | red |
| `disease_critical` | 질환 임계치 초과 | `{disease_warning}` | deep_red + 경고 아이콘 |

### NutrientAlert (도메인 모델 — 표시 전용)
| 필드 | 타입 | 설명 |
|------|------|------|
| nutrientKey | String | 영양소 키 |
| condition | String | 건강 상태 코드 |
| message | String | 경고 메시지 |
| severity | String | 심각도 (`warning` / `danger`) |

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | - | 해당 없음 (계산 결과이므로 영양 리포트 별도 저장 없음) |
| READ | 영양 리포트 화면 (`/nutrition`) | 오늘의 식단에서 영양소 합산 후 파이차트+프로그레스바 표시 |
| READ | 영양소 상세 화면 (`/nutrition/:nutrient`) | 7일 LineChart 추이 + 영양소 역할 설명 카드 |
| READ | 개인화 권장량 조회 | 건강 프로필(성별·나이·체중·활동) 기반 영양소별 맞춤 목표 계산 |
| READ | 질환별 경고 표시 | healthConditions 항목 → 위험 영양소 경고 메시지 |
| CREATE/UPDATE | 목표치 설정 화면 (`/nutrition/goals`) | 영양소별 사용자 정의 목표값 저장 |
| UPDATE | 개별 영양소 목표 편집 (인라인 AlertDialog) | 영양소 행 탭 → 목표값 직접 입력 |
| DELETE | 목표치 초기화 | 개별 또는 전체 목표를 자동 계산값으로 초기화 |

---

## 영양소 일일 권장량 기본값 (NutritionConstants)

자동 계산이 불가능한 경우 폴백으로 사용:

| 영양소 | 기본값 | 단위 |
|--------|--------|------|
| 칼로리 | 2,000 | kcal |
| 탄수화물 | 275 | g |
| 단백질 | 50 | g |
| 지방 | 78 | g |
| 식이섬유 | 28 | g |
| 당류 | 50 | g |
| 포화지방 | 20 | g |
| 나트륨 | 2,300 | mg |
| 칼륨 | 4,700 | mg |
| 칼슘 | 1,000 | mg |
| 철분 | 18 | mg |
| 비타민C | 90 | mg |

---

## 개인화 목표 산출 알고리즘 (HealthProfile 기반)

`nutritionGoalsProvider`에서 HealthProfile → `NutritionGoals` 자동 계산.
이후 `UserNutritionGoal` 테이블에 활성 항목이 있으면 해당 영양소 목표를 override.

### 칼로리
- Mifflin-St Jeor BMR × 활동계수 → TDEE
- 남성: `10×체중 + 6.25×키 - 5×나이 + 5`
- 여성: `10×체중 + 6.25×키 - 5×나이 - 161`
- 활동계수: sedentary(×1.2) / light(×1.375) / moderate(×1.55) / active(×1.725) / very_active(×1.9)
- HealthProfile 미설정 시 2,000 kcal 기본값

### 탄수화물
- TDEE × 50% / 4 (g)
- 당뇨 시: TDEE × 45% / 4

### 단백질
- `max(50g, 체중kg × 0.8)` 기본
- 신장질환 시: `체중kg × 0.8` (상한: 50g)  ← 2026-02-18 수정 (구: ×0.6, 상한 40g)
- active/very_active 시: `체중kg × 1.2`

### 지방
- TDEE × 30% / 9 (g)
- 고지혈증 시: TDEE × 25% / 9

### 나트륨
- 기본: 2,300 mg
- 고혈압 시: 1,500 mg
- 신장질환 시: 2,000 mg  ← 2026-02-18 수정 (구: 고혈압/신장질환 동일 1,500 mg)

### 칼륨
- 기본: 4,700 mg
- 신장질환 시: 2,000 mg (제한)

### 철분
- 남성: 8 mg
- 여성 19~50세: 18 mg
- 여성 51세+: 8 mg
- 빈혈 시: +4 mg 추가

### 칼슘
- 19~50세: 1,000 mg
- 51세+: 1,200 mg

### 당류
- 기본: 50 g
- 당뇨 시: 50 g  ← 2026-02-18 수정 (구: 25g → 질환 제한과 일치)

### 포화지방
- 기본: 20 g
- 고지혈증 시: 15 g

### 식이섬유
- 기본: 28 g
- 50세+: 21 g

---

## 질환별 경고 임계치 및 메시지

healthConditions 항목이 있을 때 해당 영양소가 임계치를 초과/미달하면 `disease_critical` 상태로 표시.

| 질환 | 영양소 | 방향 | 위험 임계치 | 경고 메시지 |
|------|--------|------|------------|------------|
| `hypertension` (고혈압) | sodium | 초과 | > 1,500 mg ← 수정 (구: 2,000) | `나트륨 과다 섭취는 고혈압을 악화시킵니다` |
| `hypertension` | potassium | 부족 | < 3,000 mg | `칼륨 섭취가 부족하면 혈압 조절이 어렵습니다` |
| `diabetes` (당뇨) | sugar | 초과 | > 50 g ← 수정 (구: 30) | `당류 과다 섭취는 혈당을 급격히 높입니다` |
| `diabetes` | carbohydrates | 초과 | > TDEE×55%/4 | `탄수화물 과다 섭취가 혈당 조절을 방해합니다` |
| `hyperlipidemia` (고지혈증) | saturatedFat | 초과 | > 15 g ← 수정 (구: 18) | `포화지방 과다 섭취는 고지혈증을 악화시킵니다` |
| `hyperlipidemia` | fat | 초과 | > TDEE×35%/9 | `지방 섭취가 과합니다. 심혈관 건강에 주의하세요` |
| `kidney_disease` (신장질환) | protein | 초과 | > 50 g ← 수정 (구: 40) | `단백질 과다 섭취는 신장에 큰 부담을 줍니다` |
| `kidney_disease` | potassium | 초과 | > 2,000 mg ← 수정 (구: 2,500) | `칼륨 과다 섭취는 신장질환을 심각하게 만듭니다` |
| `kidney_disease` | sodium | 초과 | > 2,000 mg ← 수정 (구: 1,200) | `나트륨 제한이 필요합니다` |
| `anemia` (빈혈) | iron | 부족 | < 8 mg | `철분이 매우 부족합니다. 빈혈이 악화될 수 있습니다` |
| `anemia` | vitaminC | 부족 | < 50 mg | `비타민C 섭취를 늘리면 철분 흡수율이 높아집니다` |

---

## 영양소 상태 판정 임계치

| 달성률 | NutrientStatus | 표시 문구 | UI |
|--------|---------------|-----------|-----|
| < 50% | `critical_low` | `매우 부족합니다` | 빨간 다운 아이콘 |
| 50% ~ 80% | `insufficient` | `부족하네요` | 주황 다운 아이콘 |
| 80% ~ 120% | `appropriate` | `적절합니다` | 초록 체크 아이콘 |
| 120% ~ 150% | `slight_excess` | `조금 과하네요` | 주황 업 아이콘 |
| > 150% | `excessive` | `과하네요` | 빨간 업 아이콘 |
| 질환 임계치 초과 | `disease_critical` | (질환별 메시지) | 빨간 경고 아이콘 + 배너 |

질환 경고는 일반 달성률 상태 위에 추가로 표시 (중첩 가능).

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| AppBar 제목 | `영양 리포트` | ✅ 수정 가능 |
| 섹션 제목 | `오늘의 영양 현황` | ✅ 수정 가능 |
| 데이터 없음 | `오늘 기록된 식사가 없습니다.` | ✅ 수정 가능 |
| 파이차트 탄수화물 | `탄수화물` | ✅ 수정 가능 |
| 파이차트 단백질 | `단백질` | ✅ 수정 가능 |
| 파이차트 지방 | `지방` | ✅ 수정 가능 |
| 영양소 수치 표시 | `{actual} / {goal} {unit}` | ✅ 수정 가능 |
| 로딩 오류 | `오류: {error}` | ✅ 수정 가능 |
| 대시보드 오늘의 영양 제목 | `오늘의 영양` | ✅ 수정 가능 |
| 대시보드 빈 상태 | `오늘 기록된 식사가 없습니다.` | ✅ 수정 가능 |
| 대시보드 상세보기 버튼 | `상세보기` | ✅ 수정 가능 |
| TabBar - 오늘 탭 | `오늘` | ✅ 수정 가능 |
| TabBar - 주간 탭 | `주간` | ✅ 수정 가능 |
| TabBar - 월간 탭 | `월간` | ✅ 수정 가능 |
| 날짜 네비게이터 - 이전 | `chevron_left` 아이콘 | - |
| 날짜 네비게이터 - 다음 | `chevron_right` 아이콘 | - |
| 달성 뱃지 - 전체 달성 | `{N}/{M} 영양소 목표 달성` 🏆 | ✅ 수정 가능 |
| 달성 뱃지 - 미달성 | `{N}/{M} 영양소 목표 달성` | ✅ 수정 가능 |
| 영양소 설명 info 버튼 | `info_outline` 아이콘 | - |
| 영양소 설명 BottomSheet - 추이 보기 | `추이 보기` | ✅ 수정 가능 |
| 상세 화면 - 데이터 없는 날 | 0으로 표시 (툴팁: 실제 수치) | - |
| 상태 - 매우 부족 | `매우 부족합니다` | ✅ 수정 가능 |
| 상태 - 부족 | `부족하네요` | ✅ 수정 가능 |
| 상태 - 적절 | `적절합니다` | ✅ 수정 가능 |
| 상태 - 조금 과함 | `조금 과하네요` | ✅ 수정 가능 |
| 상태 - 과함 | `과하네요` | ✅ 수정 가능 |
| 목표 설정 화면 AppBar | `영양소 목표 설정` | ✅ 수정 가능 |
| 목표 편집 다이얼로그 제목 | `{nutrientLabel} 목표 설정` | ✅ 수정 가능 |
| 목표 편집 힌트 | `목표값 입력 ({unit})` | ✅ 수정 가능 |
| 목표 편집 - 자동 계산 버튼 | `자동 계산값 사용` | ✅ 수정 가능 |
| 목표 편집 - 저장 버튼 | `저장` | ✅ 수정 가능 |
| 목표 전체 초기화 버튼 | `전체 초기화` | ✅ 수정 가능 |
| 목표 초기화 확인 | `모든 목표를 자동 계산값으로 초기화하겠습니까?` | ✅ 수정 가능 |
| 목표 저장 완료 스낵바 | `목표가 저장되었습니다.` | ✅ 수정 가능 |
| 목표 초기화 완료 스낵바 | `목표가 초기화되었습니다.` | ✅ 수정 가능 |
| 사용자 지정 목표 표시 | `(사용자 설정)` | ✅ 수정 가능 |
| 자동 계산 목표 출처 | `(프로필 기반 자동 계산)` | ✅ 수정 가능 |
| 질환 경고 배너 - 위험 | (질환별 메시지 — 위 임계치 표 참조) | ✅ 수정 가능 |
| 질환 경고 배너 - 경고 | (질환별 메시지 — 위 임계치 표 참조) | ✅ 수정 가능 |

---

## 시각화 규칙

### 파이차트 (오늘의 열량 구성)
- 탄수화물: `calories × 4` 기준, `AppColors.primary`
- 단백질: `protein × 4` 기준, `AppColors.secondary`
- 지방: `fat × 9` 기준, `AppColors.accent`

### 프로그레스바 (영양소별 달성률)
- `appropriate` (80~120%): `AppColors.secondary`
- `insufficient` / `critical_low`: `Colors.orange` / `colorScheme.error`
- `slight_excess` / `excessive`: `Colors.orange` / `colorScheme.error`
- `disease_critical` 중첩 시: 프로그레스바 끝에 경고 아이콘 (`warning_amber_rounded`)
- 배경: `AppColors.surface`

### 상태 뱃지 (`_NutrientStatusBadge`)
- 각 프로그레스바 행 오른쪽에 표시
- 아이콘 + 짧은 상태 문구 (최대 6자)
- 질환 경고 시: 빨간 배경 + 느낌표 아이콘

### 질환 경고 섹션 (`_DiseaseAlertSection`)
- NutritionReportScreen 상단 (파이차트 위)에 표시
- 활성 질환이 있고 해당 영양소 임계치 초과/미달 시에만 노출
- 카드 형태, 질환 아이콘 + 경고 문구
- 탭 시 해당 영양소 NutrientDetailScreen으로 이동

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| NutritionReportScreen | `/nutrition` | 오늘/주간/월간 탭 + 날짜 네비게이터 + 달성 뱃지 + 질환 경고 |
| NutrientDetailScreen | `/nutrition/:nutrient` | 7일 LineChart + 맞춤 권장량 + 영양소 설명 카드 |
| NutritionGoalSetupScreen | `/nutrition/goals` | 영양소별 목표치 직접 설정 + 초기화 |

## 화면 구성

### NutritionReportScreen
- AppBar: `영양 리포트` + 오른쪽 설정 IconButton (`tune_outlined`) → `/nutrition/goals`
- AppBar TabBar: 오늘 / 주간 / 월간
- **오늘 탭**:
  1. `_DiseaseAlertSection` — 활성 질환 + 임계치 초과 영양소 경고 카드 (조건부 표시)
  2. `_DateNavigator` (← 이전날 | 날짜 | 다음날 →)
  3. `_AchievementBadge` — {N}/{M} 영양소 목표 달성
  4. 파이차트 (칼로리 3대 영양소 비율)
  5. 프로그레스바 목록 — 각 행에 `_NutrientStatusBadge` 추가
- **주간/월간 탭**: `_AchievementBadge` + `_PeriodBarChart` (fl_chart BarChart) + 평균 프로그레스바 목록
- 각 프로그레스바 행 오른쪽: `info_outline` 버튼 → 영양소 설명 BottomSheet + `추이 보기` 버튼
- 권장량 우선순위: `userNutritionGoalsProvider`(사용자 설정) > `nutritionGoalsProvider`(프로필 기반) > `NutritionConstants`(기본값)

### NutrientDetailScreen
- `_TrendLineChart`: fl_chart LineChart — 최근 7일 일별 섭취량 + 권장량 점선
- 상단 정보 행: 현재 / 목표 / 달성률 + `_NutrientStatusBadge`
- 활성 질환 관련 영양소라면 질환 경고 카드 표시
- 권장량 출처 라벨: `(사용자 설정)` / `(프로필 기반 자동 계산)` / `(기본값)`
- 목표 편집 버튼: `edit_outlined` 아이콘 → 인라인 AlertDialog 편집
- 영양소 설명 카드: 각 12가지 영양소별 역할 설명

### NutritionGoalSetupScreen
- 12가지 영양소 목록 — 각 행에 현재 목표값 표시
- 사용자 설정 항목: `(사용자 설정)` 라벨 + 연두색 배경
- 탭 시: AlertDialog → 목표값 입력 (`TextFormField`, 숫자 전용) + `자동 계산값 사용` 버튼
- AppBar 오른쪽: `전체 초기화` 버튼 (확인 다이얼로그 후 실행)
- 저장 즉시 반영 (`effectiveGoalsProvider` 무효화)

---

## 상태 관리 (Riverpod) — nutrition_providers.dart

| Provider | 타입 | 설명 |
|----------|------|------|
| `nutritionGoalsProvider` | `NutritionGoals` | 건강 프로필 기반 맞춤 권장량 (없으면 NutritionConstants 기본값) |
| `userNutritionGoalsProvider` | `Future<List<UserNutritionGoal>>` | DB에서 사용자 정의 목표치 목록 조회 |
| `effectiveGoalsProvider` | `NutritionGoals` | userNutritionGoals override + nutritionGoals 합산 (실제 사용 목표치) |
| `nutrientStatusProvider(key, actual)` | `NutrientStatus` | 달성률 + 질환 임계치 → 상태 enum 계산 |
| `diseaseAlertsProvider` | `List<NutrientAlert>` | healthConditions + 오늘 섭취량 → 활성 경고 목록 |
| `nutritionByDateProvider(DateTime)` | `Future<NutritionReport?>` | 특정 날짜 영양 합산 |
| `nutritionHistoryProvider(int days)` | `Future<List<NutritionReport?>>` | 최근 N일 일별 리포트 |
| `weeklyAverageNutritionProvider` | `Future<NutritionReport?>` | 최근 7일 평균 |
| `monthlyAverageNutritionProvider` | `Future<NutritionReport?>` | 최근 30일 평균 |
| `nutritionGoalNotifierProvider` | `NutritionGoalNotifier` | 목표 설정·초기화 (DB 쓰기) |

### NutritionGoalNotifier 메서드
- `setGoal(String nutrientKey, double value)` — DB upsert + effectiveGoalsProvider invalidate
- `resetGoal(String nutrientKey)` — DB 삭제 (해당 영양소만)
- `resetAllGoals()` — DB 전체 삭제

### DB 추가 사항
- `user_nutrition_goals` 테이블 신규 (Drift)
- `UserNutritionGoalsDao` 신규
- `AppDatabase.schemaVersion` 증가 + `onUpgrade` 마이그레이션
- `schemaVersion` 현재 **13** (마이그레이션 이력은 app_database.dart 참조)
  - v1→v2: user_nutrition_goals 테이블 생성
  - v4→v5: ingredients 테이블 영양소 6컬럼 추가
  - v7→v8: nutrition_info/ingredients/consumption_logs에 8개 영양소 추가 (zinc, phosphorus, folate, vitaminB12, vitaminA, vitaminD, cholesterol, transFat)
  - v9→v10: ingredients에 gramsPerUnit 컬럼 추가

### 계획 모드 / 섭취 모드 전환 (NutritionReportMode)
NutritionReportScreen 상단에 `SegmentedButton<NutritionReportMode>` 추가:
- `plan` 모드: 기존 식단 플랜 기반 탭 (오늘/주간/월간, 3탭)
- `consumption` 모드: 실제 섭취 기록 기반 탭 (오늘/주간/월간/추이, 4탭)

`nutritionReportModeNotifierProvider`에서 현재 모드 관리.

### Ingredient 엔티티 확장 (2026-02-18)
`ingredients_table` / `Ingredient` 엔티티에 아래 6개 영양소 컬럼 추가됨.
`ingredients.json` 원본 데이터와 완전히 일치:

| 필드 | DB 컬럼 | 단위 | 기본값 |
|------|---------|------|--------|
| `sugarPer100g` | `sugar_per100g` | g | 0.0 |
| `saturatedFatPer100g` | `saturated_fat_per100g` | g | 0.0 |
| `calciumPer100g` | `calcium_per100g` | mg | 0.0 |
| `ironPer100g` | `iron_per100g` | mg | 0.0 |
| `potassiumPer100g` | `potassium_per100g` | mg | 0.0 |
| `vitaminCPer100g` | `vitamin_c_per100g` | mg | 0.0 |

영향받는 파일: `ingredients_table.dart`, `ingredient.dart` (Freezed), `fridge_repository_impl.dart`, `ingredient_dao.dart`, `seed_data.dart`

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 초기 | NutritionReportScreen — 파이차트 + 프로그레스바, `todayNutritionProvider` 연동 |
| 초기 | `NutrientDetailScreen` 라우터 등록 (`/nutrition/:nutrient`) |
| 2026-02-17 | `nutrition_providers.dart` 신규 생성 — `nutritionGoalsProvider`, `nutritionByDateProvider`, `nutritionHistoryProvider`, `weeklyAverageNutritionProvider`, `monthlyAverageNutritionProvider` |
| 2026-02-17 | NutritionReportScreen 전면 재작성 — 오늘/주간/월간 TabBar, 날짜 네비게이터, 달성 뱃지, 영양소 설명 BottomSheet |
| 2026-02-17 | NutrientDetailScreen 전면 재작성 — 7일 LineChart 추이, 맞춤 권장량 표시, 영양소 설명 카드 |
| 2026-02-17 | `nutritionGoalsProvider` — Mifflin-St Jeor TDEE 기반 맞춤 권장량, 프로필 없으면 NutritionConstants 폴백 |
| 2026-02-18 | `user_nutrition_goals` Drift 테이블 + `UserNutritionGoalsDao` 신규 — `getAllGoals()` Stream, `upsertGoal()`, `deleteGoal()`, `deleteAllGoals()` |
| 2026-02-18 | `AppDatabase` `schemaVersion 1→2` + `onUpgrade` 마이그레이션 (`createTable(userNutritionGoalsTable)`) |
| 2026-02-18 | `UserNutritionGoal` Freezed 엔티티, `NutrientStatus` enum (+ `NutrientStatusLabel` extension), `NutrientAlert` 도메인 모델 신규 |
| 2026-02-18 | `nutrition_providers.dart` 전면 재작성 — `userNutritionGoalsProvider`, `effectiveGoalsProvider`, `nutrientStatusProvider(key, actual)`, `diseaseAlertsProvider`, `NutritionGoalNotifier` 추가 |
| 2026-02-18 | `nutritionGoalsProvider` 개인화 세분화 — 철분(여성 19~50 18mg / 남성·51+ 8mg), 칼슘(51+ 1,200mg), 단백질(신장질환 체중×0.6 max 40g), 나트륨(고혈압/신장질환 1,500mg), 칼륨(신장질환 2,000mg), 당류(당뇨 25g), 포화지방(고지혈증 15g) |
| 2026-02-18 | `diseaseAlertsProvider` — 11개 질환-영양소 경고 규칙 구현 (hypertension·diabetes·hyperlipidemia·kidney_disease·anemia) |
| 2026-02-18 | `NutritionGoalSetupScreen` 신규 (`/nutrition/goals`) — 12영양소 목록, AlertDialog 인라인 편집, 전체 초기화 |
| 2026-02-18 | 라우터에 `/nutrition/goals` 등록 (`:nutrient` 앞 배치로 충돌 방지) |
| 2026-02-18 | `NutritionReportScreen` 전면 재작성 — `effectiveGoalsProvider` 사용, AppBar에 `tune_outlined` → `/nutrition/goals`, `_DiseaseAlertSection` (상단 경고 카드), `_NutrientStatusBadge` (행별 상태 아이콘+문구) |
| 2026-02-18 | `NutrientDetailScreen` 전면 재작성 — AppBar `edit_outlined` 목표 편집 버튼, `_SummaryCard`(현재/목표/달성률 + 상태 뱃지 + 권장량 출처 라벨), `_DiseaseAlertCard` (해당 영양소 활성 경고) |
| 2026-02-18 | 질환별 경고 임계치 전면 재정비 — `_personalizedGoalsFromProfile`, `applyHealthConditionRestrictions`, `diseaseAlerts`, `_checkDiseaseCritical` 4개 위치 간 값 불일치를 2025 KDRI 기준으로 통일 |
| 2026-02-18 | `ingredients_table.dart` + `Ingredient` 엔티티에 영양소 6개 컬럼 추가 (sugarPer100g, saturatedFatPer100g, calciumPer100g, ironPer100g, potassiumPer100g, vitaminCPer100g) |
| 2026-02-18 | `AppDatabase` `schemaVersion 4→5` + v4→v5 마이그레이션 (`addColumn` × 6) |
| 2026-02-18 | `seed_data.dart` `_seedIngredients` — 6개 신규 영양소 컬럼을 ingredients.json에서 로드하도록 수정 |
| 2026-02-18 | `fridge_repository_impl.dart` `_mapToIngredient` + `ingredient_dao.dart` `updateIngredient` — 신규 6개 필드 반영 |
| 2026-02-18 | **[버그 수정]** 영양 리포트 미동작 원인 규명 — `recipes.json` 170개 레시피 모두 nutrition 데이터 없음, `seed_data.dart`가 `nutrition_info_table`에 아무것도 삽입하지 않아 `recipe.nutritionInfo == null` → `nutritionByDateProvider`가 항상 null 반환 → `RecipeRepositoryImpl._computeNutritionFromIngredients()` 추가로 수정 |
| 2026-02-18 | **[영양소 8개 추가]** `ingredients_table`에 `vitaminAPer100g`, `vitaminDPer100g`, `cholesterolPer100g`, `transFatPer100g`, `zincPer100g`, `phosphorusPer100g`, `folatePer100g`, `vitaminB12Per100g` 컬럼 추가. `AppDatabase` `schemaVersion 9→10` (v9→v10: `addColumn(gramsPerUnit)`). `_seedIngredients()` upsert 전환, 20개 영양소 전체 시딩 |
| 2026-02-18 | **[재료 계산 정확도 개선]** 단위 변환 실패 48개 → 0개. `_unitToGrams()` 25+ 단위 추가, `_parseAmount()` 재작성(내장 그램/혼합 분수/하이픈 범위/텍스트 접두사/defaultUnit 폴백), `ingredients.json` 17개 재료 영양 데이터 수정 + 70개 재료 `gramsPerUnit` 추가. 전체 재료 계산률 94.1% |
| 2026-02-21 | **[계획/섭취 모드 분리]** `NutritionReportMode` enum(plan/consumption) + `NutritionReportModeNotifier` 추가. NutritionReportScreen 상단 `SegmentedButton` 토글 구현. 섭취 모드 시 `_consumptionTabController` (4탭: 오늘/주간/월간/추이) 전환. |
| 2026-02-21 | **[NutritionReport 20개 영양소 확장]** cholesterol, transFat, zinc, phosphorus, vitaminA, vitaminD, folate, vitaminB12 추가. NutritionReportScreen `_nutrientSpecs` 리스트 19개(칼로리 제외)로 확장, 영양소 설명 `_nutrientDescriptions` 맵 19개 항목으로 업데이트. `schemaVersion v7→v8` 마이그레이션. |

---

## 미구현 / 개선 필요 사항

- [x] NutrientDetailScreen 구현 (7일 LineChart 추이 + 영양소 설명)
- [x] 날짜 선택 기능 (← 이전날 | 오늘 | 다음날 → 네비게이터)
- [x] 주간/월간 집계 뷰 (TabBar + BarChart)
- [x] 건강 프로필 기반 맞춤형 권장량 반영
- [x] 영양소 상세 설명 (info 버튼 → BottomSheet)
- [x] 목표 달성 배지 (80%~100% 달성 영양소 수 표시)
- [x] 사용자 설정 영양소 목표치 — `user_nutrition_goals` DB 테이블 + `NutritionGoalSetupScreen`
- [x] `effectiveGoalsProvider` — `userNutritionGoals` override 합산
- [x] `NutrientStatus` 상태 판정 + `_NutrientStatusBadge` UI (부족/적절/과함 문구+아이콘)
- [x] 개인화 권장량 — 성별·나이·체중 기반 영양소별 세분화 (철분 여성 18mg, 칼슘 50세+ 1,200mg 등)
- [x] 질환별 경고 임계치 + `_DiseaseAlertSection` UI (고혈압→나트륨, 당뇨→당류 등)
- [x] `NutritionGoalSetupScreen` 라우터 등록 (`/nutrition/goals`)
- [x] NutrientDetailScreen에 목표 편집 버튼 + 권장량 출처 라벨 추가
- [x] 질환별 임계치 4개 코드 위치 간 불일치 수정 (2025 KDRI 기준 통일)
- [x] Ingredient 엔티티/DB에 영양소 6개 컬럼 추가 (ingredients.json과 완전 일치)
- [x] DB schemaVersion 4→5, v4→v5 마이그레이션 (addColumn × 6)
- [x] Ingredient 영양소 8개 추가 컬럼 (vitaminA/D/cholesterol/transFat/zinc/phosphorus/folate/vitaminB12)
- [x] DB schemaVersion 9→10, v9→v10 마이그레이션 (addColumn gramsPerUnit)
- [x] 재료 단위 변환 성공률 94.1% (단위 변환 실패 0개)
- [x] **NutritionReport 20개 영양소 확장** (cholesterol, transFat, zinc, phosphorus, vitaminA, vitaminD, folate, vitaminB12)
- [x] **NutritionReportScreen 계획/섭취 모드 분리** (SegmentedButton 토글, plan 3탭 / consumption 4탭)
