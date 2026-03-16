# 기능 요구사항 폼 — 건강 프로필 관리

---

## 기능명
건강 프로필 관리 (Health Profile)

## 기능 설명
사용자의 신체 정보(나이·성별·체중·키)와 활동 수준, 건강 상태, 영양 제한 조건을 등록·수정하는 기능.
앱 전체에서 단일 활성 프로필을 기준으로 식단 플랜 자동 생성 및 레시피 추천에 활용된다.
영양 제한(HealthRestriction)은 별도로 관리하며, 특정 영양소의 일일 최대 허용치를 설정할 수 있다.
2020 한국인 영양소 섭취기준(DRI) JSON 데이터를 기반으로 연령·성별에 따른 개인화 영양 목표를 표시하고,
삼성서울병원 식이 가이드라인과 연동하여 건강 상태(질환)별 권장·제한 식품 및 핵심 가이드라인을 제공한다.

---

## 데이터 소스

| 소스 | 경로 | 설명 |
|------|------|------|
| SQLite (Drift) | `health_profiles` 테이블 | HealthProfile CRUD |
| SQLite (Drift) | `health_restrictions` 테이블 | HealthRestriction CRUD |
| SQLite (Drift) | `diseases` 테이블 | 질환 마스터 데이터 (v8→v9 추가) |
| SQLite (Drift) | `allergens` 테이블 | 알레르겐 마스터 데이터 (v8→v9 추가) |
| SQLite (Drift) | `dietary_preferences` 테이블 | 식이 선호 마스터 데이터 (v8→v9 추가) |
| SQLite (Drift) | `reference_data` 테이블 | 공통 코드 마스터 (카테고리·단위·식사유형·보관위치 등, v8→v9 추가) |
| SQLite (Drift) | `disease_nutrient_limits` 테이블 | 질환별 영양소 일일 상한선 (v12→v13 추가, 시드 데이터 포함) |
| JSON 에셋 | `assets/data/korean_dri.json` | **2025** 한국인 영양소 섭취기준 (10연령군 × 2성별 × 16영양소 + EPA+DHA·콜린 신규) |
| JSON 에셋 | `assets/data/disease_diet_guidelines.json` | 삼성서울병원 36개 질환 식이 가이드라인 |

---

## 데이터 모델

### HealthProfile
| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | String (UUID) | - | 고유 식별자 |
| name | String | - | 이름 |
| age | int | `30` | 나이 |
| gender | String | `'unknown'` | 성별 (male/female/unknown) |
| weightKg | double? | null | 체중 (kg) |
| heightCm | double? | null | 키 (cm) |
| activityLevel | String | `'moderate'` | 활동 수준 |
| healthConditions | List\<String\> | `[]` | 건강 상태 코드 목록 |
| dietaryPreferences | List\<String\> | `[]` | 식이 선호 목록 |
| allergies | List\<String\> | `[]` | 알레르기 목록 |
| isActive | bool | `true` | 활성 여부 |
| updatedAt | DateTime | - | 수정일 |

### HealthRestriction
| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | String (UUID) | - | 고유 식별자 |
| healthProfileId | String | - | 연결 프로필 ID |
| nutrientKey | String | - | 영양소 키 (calories/sodium 등) |
| maxDailyValue | double | - | 일일 최대 허용량 |
| unit | String | - | 단위 (kcal/mg/g) |
| reason | String? | null | 제한 이유 (예: 고혈압) |
| isEnabled | bool | `true` | 활성화 여부 |

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | 건강 프로필 화면 → 프로필 생성 버튼 | 최초 프로필 생성 (Bottom Sheet 폼) |
| CREATE | 영양 제한 설정 화면 (`/health-profile/restrictions`) | 새 영양 제한 항목 추가 |
| READ | 건강 프로필 화면 (`/health-profile`) | 활성 프로필 기본 정보 + 영양 제한 목록 + 건강 상태 조회 |
| READ | BMI 자동 계산 표시 | 체중·키 기반 자동 산출 (weightKg / (heightM²)) |
| READ | TDEE 자동 산출 표시 | Mifflin-St Jeor + 활동계수 기반, 저장 없이 화면 표시만 |
| READ | 개인화 DRI 조회 (`personalizedDriProvider`) | 연령·성별 기반 2020 한국인 영양소 섭취기준 목표값 표시 |
| READ | 질환별 식이 가이드라인 조회 (`diseaseGuidelinesForProfileProvider`) | 건강 상태에 해당하는 가이드라인 표시 |
| READ | 비활성 프로필 목록 조회 (`allProfilesProvider`) | 가족 구성원 프로필 목록 표시 |
| UPDATE | 건강 프로필 화면 → 수정 버튼 | 기본 정보 수정 (Bottom Sheet 폼 — 식이 선호·알레르기·건강 상태 포함) |
| UPDATE | 영양 제한 설정 화면 | 기존 제한 수정·isEnabled 토글 (Switch) |
| UPDATE | 비활성 프로필 활성화 버튼 | `setActiveProfile` 호출 — 기존 활성 프로필 비활성화 후 전환 |
| DELETE | 영양 제한 설정 화면 | 개별 제한 삭제 / 전체 초기화 |
| DELETE | 건강 프로필 AppBar | 활성 프로필 삭제 (`showDeleteConfirmDialog` 확인 후) |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| AppBar 제목 | `건강 프로필` | ✅ 수정 가능 |
| 빈 상태 안내 | `건강 프로필을 설정해주세요.` | ✅ 수정 가능 |
| 빈 상태 버튼 | `프로필 생성` | ✅ 수정 가능 |
| 기본 정보 섹션 | `기본 정보` | ✅ 수정 가능 |
| 영양 제한 섹션 | `영양 제한` | ✅ 수정 가능 |
| 영양 제한 없음 | `설정된 영양 제한이 없습니다.` | ✅ 수정 가능 |
| 영양 제한 설정 버튼 | `설정` | ✅ 수정 가능 |
| 건강 상태 섹션 | `건강 상태` | ✅ 수정 가능 |
| Bottom Sheet - 생성 제목 | `프로필 생성` | ✅ 수정 가능 |
| Bottom Sheet - 수정 제목 | `프로필 수정` | ✅ 수정 가능 |
| 이름 필드 | `이름 *` | ✅ 수정 가능 |
| 이름 유효성 오류 | `이름을 입력하세요` | ✅ 수정 가능 |
| 저장 버튼 | `저장` | ✅ 수정 가능 |
| 영양 제한 수치 표시 | `{nutrientKey} ≤ {maxDailyValue} {unit}` | ✅ 수정 가능 |
| 로딩 오류 | `오류: {error}` | ✅ 수정 가능 |
| 활성 프로필 배지 | `활성 프로필` | ✅ 수정 가능 |
| DRI 섹션 제목 | `한국인 영양소 섭취기준 (2020)` | ✅ 수정 가능 |
| DRI 연령 그룹 없음 | `해당 연령에 맞는 섭취기준 데이터를 찾을 수 없습니다.` | ✅ 수정 가능 |
| DRI 질환 조정 섹션 | `질환별 조정사항` | ✅ 수정 가능 |
| DRI 출처 표기 | `출처: 보건복지부 2020 한국인 영양소 섭취기준` | ✅ 수정 가능 |
| 가이드라인 섹션 제목 | `질환별 식이 가이드라인` | ✅ 수정 가능 |
| 가이드라인 없음 | `해당 건강 상태에 맞는 가이드라인이 없습니다.` | ✅ 수정 가능 |
| 가이드라인 권장 식품 라벨 | `권장 식품` | ✅ 수정 가능 |
| 가이드라인 제한 식품 라벨 | `제한 식품` | ✅ 수정 가능 |
| 가이드라인 출처 표기 | `출처: 삼성서울병원 영양팀` | ✅ 수정 가능 |
| TDEE 섹션 제목 | `예상 일일 칼로리 소비량 (TDEE)` | ✅ 수정 가능 |
| TDEE 측정 불가 | `체중과 키를 입력하면 TDEE를 계산할 수 있습니다.` | ✅ 수정 가능 |
| TDEE 계산식 안내 | `Mifflin-St Jeor 공식 기반 추정값` | ✅ 수정 가능 |
| 비활성 프로필 섹션 제목 | `다른 프로필` | ✅ 수정 가능 |
| 비활성 프로필 없음 | `다른 프로필 추가` | ✅ 수정 가능 |
| 프로필 활성화 버튼 | `활성화` | ✅ 수정 가능 |
| 알레르기 직접 입력 버튼 | `직접 입력` | ✅ 수정 가능 |
| 알레르기 직접 입력 힌트 | `알레르기 항목 입력` | ✅ 수정 가능 |

---

## 활동 수준 옵션

| 값 | 표시 라벨 |
|----|----------|
| `sedentary` | 비활동적 |
| `light` | 가벼운 활동 |
| `moderate` | 보통 활동 |
| `active` | 활발한 활동 |
| `very_active` | 매우 활발 |

---

## 성별 옵션

| 값 | 표시 라벨 |
|----|----------|
| `male` | 남성 |
| `female` | 여성 |
| `unknown` | 미설정 |

---

## 건강 상태 코드

| 코드 | 한글 라벨 |
|------|----------|
| `hypertension` | 고혈압 |
| `diabetes` | 당뇨 |
| `hyperlipidemia` | 고지혈증 |
| `kidney_disease` | 신장질환 |
| `anemia` | 빈혈 |

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| HealthProfileScreen | `/health-profile` | 프로필 조회·생성·수정 |
| RestrictionSetupScreen | `/health-profile/restrictions` | 영양 제한 설정 |

---

## 상태 관리 (Riverpod)

| Provider | 타입 | 설명 |
|----------|------|------|
| `activeHealthProfileProvider` | `Future<ProfileWithRestrictions?>` | isActive=true 프로필 + 제한 목록 |
| `allProfilesProvider` | `Future<List<HealthProfile>>` | 전체 프로필 목록 (활성 + 비활성) |
| `healthProfileNotifierProvider` | `HealthProfileNotifier` | 저장·삭제·제한 CRUD·프로필 전환 |
| `driRawDataProvider` | `Future<Map<String, dynamic>>` | `korean_dri.json` 원시 데이터 로딩 |
| `diseaseGuidelinesRawProvider` | `Future<List<dynamic>>` | `disease_diet_guidelines.json` 원시 데이터 로딩 |
| `personalizedDriProvider(HealthProfile)` | `Future<DriResult?>` | 연령·성별 기반 개인화 DRI 목표 계산 + 질환별 목표값 직접 조정 |
| `diseaseGuidelinesForProfileProvider(HealthProfile)` | `Future<List<Map>>` | 건강 상태에 해당하는 가이드라인 필터링 |
| `diseasesProvider` | `Stream<List<DiseasesTableData>>` | 질환 마스터 목록 스트림 (`master_data_providers.dart`) |
| `allergensProvider` | `Stream<List<AllergensTableData>>` | 알레르겐 마스터 목록 스트림 |
| `dietaryPreferencesProvider` | `Stream<List<DietaryPreferencesTableData>>` | 식이 선호 마스터 목록 스트림 |
| `referenceDataProvider(type)` | `Future<List<ReferenceDataTableData>>` | 공통 코드 조회 (type: 'recipe_category'/'ingredient_category'/'meal_type'/'storage_location'/'unit') |
| `recipeCategoriesProvider` | `Future<List<String>>` | 레시피 카테고리 목록 (`referenceData` 파생) |
| `ingredientCategoriesProvider` | `Future<List<String>>` | 재료 카테고리 목록 |
| `mealTypesProvider` | `Future<List<ReferenceDataTableData>>` | 식사 유형 목록 |
| `storageLocationsProvider` | `Future<List<ReferenceDataTableData>>` | 보관 위치 목록 |
| `unitsProvider` | `Future<List<String>>` | 단위 목록 |

### 새로고침 대상

| 이벤트 | invalidate 대상 |
|--------|----------------|
| 프로필 저장/수정 | `activeHealthProfileProvider`, `allProfilesProvider` |
| 프로필 활성화 전환 | `activeHealthProfileProvider`, `allRestrictionsProvider`, `allProfilesProvider` |
| DRI·가이드라인 (에셋 기반) | 앱 재시작 없이 캐시 유지 (AutoDispose) |

---

## 화면 구성

### HealthProfileScreen
- `_ActiveProfileBadge`: 상단 "활성 프로필" 라벨 카드
- 기본 정보 카드 (BMI, 나이, 성별, 활동 수준)
- `_TdeeCard`: TDEE 자동 산출 및 카테고리 배지 (데이터 없으면 안내 텍스트)
- `_DriCard`: 2020 한국인 영양소 섭취기준 카드
  - 8개 주요 영양소(에너지, 단백질, 탄수화물, 식이섬유, 나트륨, 칼슘, 철분, 비타민C) 표시
  - 질환별 조정사항(diseaseAdjustments) 오렌지 텍스트로 표시
  - 연령 그룹 라벨 배지 표시
- `_DiseaseGuidelinesCard`: 질환별 식이 가이드라인 카드 (healthConditions 비어있으면 미표시)
  - `_GuidelineItem`: 질환명 헤더 클릭으로 접기/펼치기
  - 핵심 가이드라인 최대 5개
  - 권장 식품·제한 식품 각각 최대 5개 (그린/레드 칩)
- 영양 제한 카드 → RestrictionSetupScreen 이동
- 건강 상태 및 식이 정보 카드 (healthConditions / dietaryPreferences / allergies 칩)
- `_InactiveProfilesSection`: 비활성 프로필 목록 + 활성화 버튼 + 삭제 버튼
- AppBar actions: 삭제 IconButton (showDeleteConfirmDialog)
- 수정 버튼: `_ProfileEditorSheet` BottomSheet

### _ProfileEditorSheet (BottomSheet 폼)
- 기본 정보: 이름, 나이, 성별, 체중, 키, 활동 수준
- `_MultiSelectSection`: 식이 선호 (채식/비건/글루텐프리 등)
- 알레르기: 사전 정의 8종 칩 + `직접 입력` ActionChip (AlertDialog)
- 건강 상태: 사전 정의 5종 코드 Multi-select

---

## 비즈니스 규칙

- 활성 프로필(isActive=true)은 **1개**만 존재 — `setActiveProfile`이 원자적으로 전환
- BMI = 체중(kg) / 키(m)² — 체중과 키 모두 입력된 경우에만 표시
- TDEE = Mifflin-St Jeor BMR × 활동계수 — 저장 없이 표시 전용
- 영양 제한은 식단 플랜 생성 시 레시피 필터링 기준으로 사용됨
- DRI 연령 그룹 범위 외(미성년 등) → `personalizedDriProvider` null 반환
- gender = 'female'이면 여성 데이터, 그 외(`male`/`unknown`)는 모두 남성 데이터 사용
- `applyHealthConditionRestrictions` 자동 제한 (2025 KDRI + 각 학회 기준):
  - hypertension: sodium ≤ 1,500mg (2025 KDRI 목표섭취량)
  - diabetes: sugar ≤ 50g, carbohydrates ≤ 275g, saturatedFat ≤ 15g
  - hyperlipidemia: saturatedFat ≤ 15g, cholesterol ≤ 200mg, transFat ≤ 2g
  - kidney_disease: protein ≤ weightKg × 0.8g (체중 기반, 미입력 시 50g), sodium ≤ 2,000mg, potassium ≤ 2,000mg, phosphorus ≤ 800mg
  - anemia: iron ≤ 45mg (식사 상한섭취량 기준)
  - 복합 질환: 동일 영양소에 더 엄격한 값 자동 선택 (예: 고혈압+신장질환 → sodium=1,500mg)
- 가이드라인 매핑: hypertension·hyperlipidemia → 심혈관질환, diabetes → 당뇨병, kidney_disease → 신장질환, anemia → 빈혈
- 드롭다운 단위: ingredient.unit이 기본 목록에 없어도 Set으로 자동 포함 (중복 방지)

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 초기 | HealthProfileScreen, RestrictionSetupScreen 기본 CRUD |
| 초기 | BMI 자동 계산 (`bmi` 계산 프로퍼티 — 키 0이거나 null이면 null 반환) |
| 초기 | `activeHealthProfileProvider` — isActive=true 프로필 + 제한 목록 조회 |
| 2026-02-17 | Repository 전 쓰기 작업에 `[ReFeco][HealthProfile]` 태그 debugPrint 로깅 추가 |
| 2026-02-17 | 단위 테스트 작성: `HealthProfile` entity (bmi null 처리·계산 정확도, activityLevelLabel) — 총 12개 테스트 전체 통과 |
| 2026-02-17 | DAO/Repository에 `getAllProfiles`, `setActiveProfile` 추가 — 다중 프로필 전환 지원 |
| 2026-02-17 | HealthProfileScreen에 `_ActiveProfileBadge`, `_InactiveProfilesSection` 추가 — 비활성 프로필 목록 및 활성화 전환 |
| 2026-02-17 | `_TdeeCard` 추가 — Mifflin-St Jeor + 활동계수 기반 TDEE 자동 산출 표시 |
| 2026-02-17 | 알레르기 직접 입력 기능 추가 — 자유 텍스트 AlertDialog + 커스텀 칩 삭제 |
| 2026-02-18 | `assets/data/korean_dri.json` 생성 — 2020 한국인 영양소 섭취기준 (9연령군 × 2성별 × 14영양소) |
| 2026-02-18 | `assets/data/disease_diet_guidelines.json` 생성 — 삼성서울병원 36개 질환 식이 가이드라인 |
| 2026-02-18 | `dri_provider.dart` 추가 — NutrientGoal·DriResult 모델, personalizedDriProvider, diseaseGuidelinesForProfileProvider |
| 2026-02-18 | `health_profile_providers.dart` — kidney_disease·anemia 자동 영양 제한 추가 |
| 2026-02-18 | `health_profile_screen.dart` — `_DriCard`(한국인 DRI 카드)·`_DiseaseGuidelinesCard`(질환 가이드라인 카드) 추가 |
| 2026-02-18 | `add_fridge_item_screen.dart` — 단위 드롭다운 버그 수정 (ingredient.unit이 기본 목록 외일 때 assertion 오류) |
| 2026-02-18 | DRI 프로바이더 단위 테스트 34개 추가 (personalizedDri 12개 + diseaseGuidelinesForProfile 10개 + entity 12개) |
| 2026-02-18 | `_DriCard` — 표시 영양소 8개→14개 전체 확장 (energy, protein, carbohydrate, fiber, sodium, potassium, calcium, iron, zinc, vitaminC, vitaminD, folate, vitaminB12, vitaminA) |
| 2026-02-18 | `_GuidelineItem` — 가이드라인·권장식품·제한식품 각 섹션에 "더 보기"/"접기" TextButton 추가 (기본 5개 미리보기, 초과 시 버튼 노출) |
| 2026-02-18 | `korean_dri.json` — 2020→2025 업데이트: EPA+DHA 충분섭취량 신규(남 19-49: 200mg, 50+: 250mg), 콜린 충분섭취량 신규(남 19+: 480mg, 여 19+: 390mg), 나트륨 소아·청소년 AI 하향 조정 |
| 2026-02-18 | `dri_provider.dart` — NutrientGoal에 `isDiseaseAdjusted`·`adjustedReason` 추가, DriResult에 `diseaseNotes` 추가, `personalizedDri`에서 질환별 DRI 목표값 직접 수정 (adjustedNutrients, maxGoals, minGoals, 체중 기반 신장질환 단백질 계산, 빈혈 철 multiplier) |
| 2026-02-18 | `health_profile_providers.dart` — `applyHealthConditionRestrictions` 개선: 복합 질환 시 더 엄격한 값 통합, weightKg 파라미터 추가, 2025 KDRI 기반 값 업데이트 (당뇨 탄수화물 275g, 고지혈증 트랜스지방 2g 추가) |
| 2026-02-18 | `restriction_setup_screen.dart` — 빈혈(anemia) 칩 추가, 질환별 설명 카드(_DiseaseConditionCard), 직접 추가 다이얼로그에 DRI 힌트 표시, 각 칩에 설정 내용 미리보기 |
| 2026-02-18 | `health_profile_screen.dart` — `_DriCard` 2020→2025 라벨 변경, EPA+DHA·콜린 표시 추가, 질환 조정 배지·아이콘·색상 표시, 질환별 안내 문구(diseaseNotes) 표시 |
| 2026-02-21 | **[마스터 데이터 테이블 추가]** `DiseasesTable`, `AllergensTable`, `DietaryPreferencesTable`, `ReferenceDataTable` Drift 테이블 생성. `schemaVersion v8→v9` 마이그레이션. 각 DAO(`DiseasesDao`, `AllergensDao`, `DietaryPreferencesDao`, `ReferenceDataDao`) 추가. `master_data_providers.dart` 생성 — diseases/allergens/dietaryPreferences/referenceData/recipeCategories/ingredientCategories/mealTypes/storageLocations/units 프로바이더 |
| 2026-02-21 | **[DiseaseNutrientLimitsTable 추가]** 질환별 영양소 일일 상한선 DB 마스터 테이블. `schemaVersion v12→v13` 마이그레이션 + 시드 데이터 INSERT OR REPLACE: 고혈압(sodium 2000mg), 당뇨(sugar 25g, carbohydrates 150g), 고지혈증(saturatedFat 15g, cholesterol 200mg), 신장질환(protein 50g, potassium 2000mg). `DiseaseNutrientLimitsDao` 추가. |

---

## 미구현 / 개선 필요 사항

- [x] 식이 선호(dietaryPreferences) 편집 UI
- [x] 알레르기(allergies) 편집 UI — 사전 정의 칩 + 직접 입력 지원
- [x] 건강 상태(healthConditions) 편집 UI
- [x] 영양 제한 isEnabled 토글 UI
- [x] 다중 프로필 지원 — 비활성 프로필 목록 + 활성화 전환 (최대 인원 제한 없음)
- [x] 프로필 삭제 기능
- [x] 권장 섭취량 자동 산출 — Mifflin-St Jeor TDEE 계산, 표시 전용 (저장 없음)
- [x] 2020 한국인 영양소 섭취기준(DRI) 연동 — 연령·성별 개인화 목표 표시
- [x] 삼성서울병원 질환별 식이 가이드라인 연동 — 권장·제한 식품 표시
- [x] kidney_disease·anemia 자동 영양 제한 적용
- [x] 드롭다운 단위 버그 수정 (기본 목록 외 단위 허용)
- [x] DRI 전체 14개 영양소 확장 표시 (energy, protein, carbohydrate, fiber, sodium, potassium, calcium, iron, zinc, vitaminC, vitaminD, folate, vitaminB12, vitaminA)
- [x] 가이드라인 카드 "더 보기" 기능 — 핵심 가이드라인·권장식품·제한식품 각 섹션 5개 이상 시 "더 보기 (N개 더)"/"접기" 토글 버튼
- [ ] nutrition 화면에서 DRI 기반 영양소 달성률 표시 (일일 섭취량 vs DRI 목표)
- [ ] 소아·청소년(3-18세) 프로필 지원 확대 — 현재 DRI 데이터는 있으나 UI 미최적화
- [ ] EPA+DHA·콜린 실제 섭취량 추적 (현재 DRI 목표만 표시, 섭취량 데이터 미연동)
- [ ] 질환 단계(CKD 1-5기 등) 세분화 — 현재 단순 on/off 방식
- [ ] DRI 기반 자동 제한 후 사용자가 값 수동 조정 시 overrideReason 기록
- [ ] `_ProfileEditorSheet` — 건강 상태 목록을 `diseasesProvider` DB 기반으로 교체 (현재 하드코딩 5종)
- [ ] `_ProfileEditorSheet` — 알레르기 목록을 `allergensProvider` DB 기반으로 교체 (현재 하드코딩 8종 + 직접 입력)
- [ ] `_ProfileEditorSheet` — 식이 선호 목록을 `dietaryPreferencesProvider` DB 기반으로 교체 (현재 하드코딩)
- [ ] `applyHealthConditionRestrictions` — `DiseaseNutrientLimitsTable` DB 기반 제한값으로 교체 (현재 코드에 하드코딩된 수치 사용)
