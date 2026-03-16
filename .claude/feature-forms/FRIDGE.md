# 기능 요구사항 폼 — 냉장고 식재료 관리

---

## 기능명
냉장고 식재료 관리 (Fridge)

## 기능 설명
냉장고에 보관 중인 식재료를 등록·조회·수정·삭제하는 기능.
유통기한 임박 재료를 별도로 표시하고, 재료 검색 및 보관 위치(냉장/냉동/실온)를 관리한다.
식재료는 미리 정의된 Ingredient 마스터 데이터를 기반으로 추가된다.

---

## 데이터 모델

### FridgeItem
| 필드 | 타입 | 설명 |
|------|------|------|
| id | String (UUID) | 고유 식별자 |
| ingredientId | String | 연결된 재료 ID |
| quantity | double | 수량 |
| unit | String | 단위 (g, ml, 개 등) |
| expirationDate | DateTime? | 유통기한 (선택) |
| storageLocation | String | 보관 위치 (refrigerator/freezer/room_temp) |
| notes | String? | 메모 (선택) |
| addedAt | DateTime | 등록일 |
| updatedAt | DateTime | 수정일 |
| ingredient | Ingredient? | 조인된 재료 정보 |

### Ingredient (마스터)
| 필드 | 타입 | 설명 |
|------|------|------|
| id | String | 고유 식별자 |
| name | String | 재료명 |
| category | String | 분류 |
| defaultUnit | String | 기본 단위 |

### FridgeLeftover (남은음식·반찬 — DB 테이블: fridge_leftovers)

`FridgeItem`과 달리 ingredientId 없이 자유 입력 `name`을 사용한다.

| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | String (UUID) | - | 고유 식별자 |
| name | String | - | 음식명 (자유 입력) |
| quantity | double | - | 수량 |
| unit | String | - | 단위 |
| expirationDate | DateTime? | null | 유통기한 (선택) |
| storageLocation | String | `'refrigerator'` | 보관 위치 |
| notes | String? | null | 메모 |
| linkedRecipeId | String? | null | 연결 레시피 ID. 설정 시 해당 레시피 영양 데이터 사용 |
| manualCalories | double? | null | 수동 입력 칼로리 (레시피 미연결 시) |
| manualProtein | double? | null | 수동 입력 단백질 |
| manualCarbohydrates | double? | null | 수동 입력 탄수화물 |
| manualFat | double? | null | 수동 입력 지방 |
| addedAt | DateTime | currentDateTime | 등록일 |
| updatedAt | DateTime | currentDateTime | 수정일 |

#### FridgeLeftover 계산 프로퍼티
| getter | 설명 |
|--------|------|
| `isExpired` | expirationDate가 현재 시각 이전 |
| `isExpiringSoon` | expirationDate가 3일 이내 (만료 포함) |
| `storageLocationLabel` | `'냉장'`/`'냉동'`/`'실온'` |

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | 재료 추가 화면 (`/fridge/add`) | 재료 선택 → 수량·유통기한·보관위치 입력 후 저장 |
| READ | 냉장고 목록 화면 (`/fridge`) | 전체 재료 목록 조회. 유통기한 임박 섹션 상단 노출 |
| READ | 재료 상세 화면 (`/fridge/:itemId`) | 개별 재료 상세 정보 조회 (유통기한 경과 여부 포함) |
| READ | 유통기한 임박 조회 | 3일 이내 유통기한 재료 자동 필터링 |
| READ | 재료 검색 | 이름으로 Ingredient 마스터 검색 |
| UPDATE | 재료 상세 화면 | 수량·유통기한·보관위치·메모 수정 |
| DELETE | 목록 팝업 메뉴 / 상세 화면 | 재료 삭제 (확인 다이얼로그 없음 — 추가 필요) |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| 목록 빈 상태 | `냉장고가 비어있습니다.` | ✅ 수정 가능 |
| 목록 빈 상태 서브 | `재료를 추가해보세요.` | ✅ 수정 가능 |
| 유통기한 임박 섹션 헤더 | `유통기한 임박 ({count})` | ✅ 수정 가능 |
| 재료 목록 섹션 헤더 | `재료 목록 ({count})` | ✅ 수정 가능 |
| 유통기한 표시 | `유통기한: {yyyy.MM.dd}` | ✅ 수정 가능 |
| 팝업 메뉴 - 상세 | `상세 보기` | ✅ 수정 가능 |
| 팝업 메뉴 - 삭제 | `삭제` | ✅ 수정 가능 |
| 로딩 오류 | `오류: {error}` | ✅ 수정 가능 |
| 재료 추가 성공 | *(현재 없음 — 추가 필요)* `재료가 추가되었습니다.` | ✅ 수정 가능 |
| 삭제 확인 | *(현재 없음 — 추가 필요)* `{재료명}을 삭제하시겠습니까?` | ✅ 수정 가능 |

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| FridgeScreen | `/fridge` | 전체 재료 목록 (유통기한 임박 우선 표시) |
| AddFridgeItemScreen | `/fridge/add` | 새 재료 추가 폼 |
| FridgeItemDetailScreen | `/fridge/:itemId` | 재료 상세 조회 및 수정/삭제 |

---

## 보관 위치 옵션

| 값 | 표시 라벨 |
|----|----------|
| `refrigerator` | 냉장 |
| `freezer` | 냉동 |
| `room_temp` | 실온 |

---

## 비즈니스 규칙

- 유통기한 임박 기준: 오늘로부터 **3일 이내** (isExpiringSoon)
- 유통기한 만료: 현재 시각 이전 (isExpired)
- 재료 추가 시 Ingredient 마스터에서 선택 (자유 입력 아님)
- 삭제 시 확인 다이얼로그 표시 후 처리 (`core/utils/dialog_utils.dart` → `showDeleteConfirmDialog`)

---

## 상태 관리 (Riverpod)

| Provider | 타입 | 설명 |
|----------|------|------|
| `fridgeRepositoryProvider` | `FridgeRepository` | 레포지토리 DI |
| `fridgeItemsProvider` | `Stream<List<FridgeItem>>` | 전체 재료 스트림 |
| `expiringItemsProvider` | `Future<List<FridgeItem>>` | 3일 내 유통기한 재료 |
| `expiredItemsProvider` | `List<FridgeItem>` | 만료 재료 리스트 (fridgeItemsProvider 파생) |
| `allIngredientsProvider` | `Future<List<Ingredient>>` | 마스터 재료 전체 목록 |
| `fridgeLeftoversProvider` | `Stream<List<FridgeLeftover>>` | 남은음식·반찬 스트림 |
| `leftoverByIdProvider(id)` | `Future<FridgeLeftover?>` | ID로 단일 남은음식 조회 |
| `fridgeNotifierProvider` | `FridgeNotifier` | FridgeItem + FridgeLeftover CRUD |

### FridgeNotifier 메서드
| 메서드 | 설명 |
|--------|------|
| `addItem(FridgeItem)` | 재료 추가 |
| `updateItem(FridgeItem)` | 재료 수정 |
| `deleteItem(String id)` | 재료 삭제 |
| `deleteExpiredItems()` | 만료 재료 일괄 삭제 → 삭제 개수 반환 |
| `addLeftover(FridgeLeftover)` | 남은음식 추가 |
| `updateLeftover(FridgeLeftover)` | 남은음식 수정 |
| `deleteLeftover(String id)` | 남은음식 삭제 |

## 로컬 상태 (FridgeScreen)

| 상태 | 위치 | 설명 |
|------|------|------|
| `_searchQuery` | `_FridgeScreenState` | 검색어 (로컬 setState) |
| `_locationFilter` | `_FridgeScreenState` | 보관 위치 필터 (`'all'` / `'refrigerator'` / `'freezer'` / `'room_temp'`) |
| `_sortBy` | `_FridgeScreenState` | 정렬 기준 (`'expiry'` / `'name'` / `'addedAt'` / `'quantity'`) |

검색·위치 필터·정렬은 `fridgeItemsProvider` 스트림 데이터를 클라이언트 사이드에서 결합해 적용한다.
`fridgeLeftoversProvider`는 FridgeScreen에서 별도로 watch하여 남은음식 섹션을 표시한다.

---

## 유틸리티

| 함수 | 파일 | 설명 |
|------|------|------|
| `showDeleteConfirmDialog` | `core/utils/dialog_utils.dart` | 삭제 확인 다이얼로그 (공용) |
| `showSuccessSnackBar` | `core/utils/dialog_utils.dart` | 성공 스낵바 (공용) |

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 초기 | FridgeScreen, AddFridgeItemScreen, FridgeItemDetailScreen 기본 CRUD |
| 초기 | 유통기한 임박 섹션, 재료 삭제 확인 다이얼로그, 추가 완료 스낵바 |
| 초기 | 검색 기능(`_searchQuery`), 보관 위치 필터(`_locationFilter`), 만료 일괄 삭제 AppBar 버튼 |
| 3차 | 재료 이미지 표시 (`ingredient.imageUrl` → `Image.network` + fallback) |
| 3차 | 일괄 삭제 다이얼로그 카운트 표시 개선, `expiredItemsProvider` 리액티브 연결 |
| 3차 | `FridgeItemDetailScreen` 삭제 버튼 `showDeleteConfirmDialog` 통일 |
| 2026-02-17 | 단위 테스트 작성: `FridgeItem` entity (isExpired·isExpiringSoon·storageLocationLabel), `AddFridgeItem`·`GetAllFridgeItems`·`GetExpiringItems` usecase — 총 18개 테스트 전체 통과 |
| 2026-02-18 | 재료 정렬 기능 추가: `_sortBy` 상태 + AppBar PopupMenuButton (유통기한임박순/이름순/추가일최신순/수량많은순). 단위 테스트 `fridge_sort_test.dart` 6개 통과 |
| 2026-02-21 | **[FridgeLeftover 신규]** `FridgeLeftover` Freezed 엔티티, `FridgeLeftoversTable` Drift 테이블, `FridgeLeftoverDao` 추가. `schemaVersion v11→v12` 마이그레이션: `fridge_leftovers` 테이블 생성 + `meal_plan_entries`에 `leftover_item_id` 컬럼 추가. `FridgeRepository`에 `watchAllLeftovers`, `getLeftoverById`, `addLeftover`, `updateLeftover`, `deleteLeftover` 추가. `fridgeLeftoversProvider`, `leftoverByIdProvider` 추가. `FridgeNotifier`에 남은음식 CRUD 메서드 추가. FridgeScreen에서 `fridgeLeftoversProvider` watch하여 남은음식 섹션 표시. |

---

## 미구현 / 개선 필요 사항

- [x] 재료 삭제 전 확인 다이얼로그 추가
- [x] 재료 추가 완료 스낵바 알림
- [x] 유통기한 만료 재료 일괄 삭제 기능
- [x] 재료 검색/필터 기능 (목록 화면)
- [x] 보관 위치별 필터링
- [x] 재료 이미지 표시 (`imageUrl` URL 기반 표시, 업로드 미지원)
- [x] 재료 정렬 기능 (유통기한 임박순 / 이름순 / 추가일 최신순 / 수량 많은 순)
- [x] **FridgeLeftover 엔티티 + 테이블** — 남은음식·반찬 자유 입력, 레시피 연결 또는 수동 영양 입력
- [x] **FridgeLeftoversProvider** — `fridgeLeftoversProvider` + `leftoverByIdProvider`
- [x] **FridgeNotifier 남은음식 CRUD** — addLeftover, updateLeftover, deleteLeftover
- [ ] **남은음식 추가 화면** — 자유 입력 이름 + 레시피 연결 선택 UI
- [ ] **남은음식 유통기한 알림** — FridgeItem과 동일한 3일 기준 임박 표시
