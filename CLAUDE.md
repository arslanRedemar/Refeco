# ReFeco - 개발 가이드

냉장고 식재료 관리, 레시피 추천, 영양 리포트, 식단 플랜, 건강 상태 관리 Flutter 앱.

## 기술 스택

- **프레임워크**: Flutter (Web, Android, iOS)
- **상태관리**: Riverpod (riverpod_annotation + 코드 생성)
- **로컬 DB**: Drift (SQLite) + drift_flutter
- **라우팅**: GoRouter
- **불변 모델**: Freezed
- **차트**: fl_chart

## 프로젝트 구조

Feature-First 아키텍처를 따릅니다:

```
lib/
├── core/
│   ├── constants/      # 앱 전역 상수
│   ├── errors/         # 에러/실패 타입
│   ├── providers/      # 공용 Riverpod 프로바이더
│   ├── router/         # GoRouter 설정
│   └── theme/          # 앱 테마
├── database/
│   ├── tables/         # Drift 테이블 정의
│   ├── daos/           # Data Access Objects
│   └── connection/     # 플랫폼별 DB 연결
├── features/
│   ├── <feature>/
│   │   ├── data/
│   │   │   └── repositories/  # 레포지토리 구현체
│   │   ├── domain/
│   │   │   ├── entities/      # Freezed 불변 모델
│   │   │   ├── repositories/  # 레포지토리 인터페이스
│   │   │   └── usecases/      # 비즈니스 로직
│   │   └── presentation/
│   │       ├── providers/     # Riverpod 프로바이더
│   │       └── screens/       # UI 화면
└── main.dart
```

현재 피처: `fridge`, `recipe`, `meal_plan`, `nutrition`, `health_profile`, `dashboard`

---

## 개발 워크플로우

> **컨펌 규칙**: 각 단계 완료 후, 다음 단계로 넘어가기 전에 반드시 사용자에게
> 완료 내용을 요약하고 진행 여부를 확인받아야 합니다.
> 사용자가 명시적으로 "진행", "다음", "계속" 등의 승인 응답을 하지 않으면
> 다음 단계를 임의로 시작하지 않습니다.

---

### TDD 원칙 (Test-Driven Development)

이 프로젝트는 **Red → Green → Refactor** 사이클을 기반으로 개발합니다.

```
🔴 Red    — 실패하는 테스트를 먼저 작성한다 (2단계)
🟢 Green  — 테스트를 통과시키는 최소한의 코드를 구현한다 (3~9단계)
🔵 Refactor — 테스트를 유지하며 코드 품질을 개선한다 (10단계)
```

**핵심 규칙**:
- 테스트 없이 구현 코드를 작성하지 않는다.
- 각 구현 단계는 `flutter test`로 🟢 Green을 확인한 뒤에야 다음 단계로 이동한다.
- 테스트가 실패하면 구현을 멈추고 원인을 먼저 수정한다.
- 구현 도중 스펙이 바뀌면 코드가 아닌 **테스트부터 먼저 수정**한다.

**레이어별 TDD 대상**:
| 레이어 | 테스트 종류 | 격리 방법 |
|--------|------------|----------|
| Domain (entity, usecase) | Unit Test | `mocktail` Mock Repository |
| Data (repository impl) | Unit Test | `NativeDatabase.memory()` |
| Presentation (provider) | Unit Test | `ProviderContainer` |
| UI (screen) | Widget Test | `pumpWidget` + Mock Provider |

---

### 1단계: 새 기능 설계

새 기능을 추가할 때는 먼저 요구사항 폼을 작성합니다.

**사용 스킬**: `create-feature-form`
```
/create-feature-form
```
- 기능의 엔티티, 레포지토리, 유스케이스, UI를 구조화해서 마크다운 폼으로 저장
- 저장 경로: `.claude/feature-forms/<FEATURE>.md`

> ⏸ **컨펌 포인트**: 폼 작성 완료 후 내용을 사용자에게 보여주고
> 다음 **세 가지 경로 중 하나**를 선택하도록 안내할 것:
>
> **A) 자동 구현** — `feature-implementer` 에이전트로 3~10단계를 한 번에 처리
> ```
> feature-implementer 에이전트로 구현할까요?
> ```
> → 에이전트가 도메인·데이터·프레젠테이션 레이어를 순서대로 구현하고 빌드/분석까지 완료
>
> **B) 단계별 수동 구현** — 2단계(테스트 먼저 작성)부터 직접 진행
>
> **C) 폼 직접 수정 후 동기화** — 사용자가 폼을 편집하면 `feature-form-sync` 에이전트 실행
> → 에이전트가 수정된 폼을 읽고 변경사항을 코드베이스 전 레이어에 반영

---

### 1.5단계: 폼 수정 → 코드 동기화 (필요 시)

사용자가 생성된 폼(`.claude/feature-forms/<FEATURE>.md`)을 직접 편집한 경우,
반드시 `feature-form-sync` 에이전트를 실행해 코드베이스를 폼에 맞게 동기화한다.

**사용 에이전트**: `feature-form-sync`

**트리거 조건**:
- 사용자가 폼의 엔티티 필드 추가/삭제/수정
- 유스케이스 변경, 레포지토리 인터페이스 수정
- 화면 구성 또는 데이터 소스 변경
- 구현 도중 요구사항이 바뀌어 폼을 먼저 수정한 경우

**TDD 적용**: 폼이 변경되면 테스트 파일도 함께 수정한다.
스펙 변경 → 테스트 수정(🔴 Red) → 구현 수정(🟢 Green) 순서를 지킨다.

**에이전트가 처리하는 범위**:
- Domain Layer — 엔티티, 레포지토리 인터페이스, 유스케이스
- Data Layer — 레포지토리 구현체, DB 매핑
- Presentation Layer — 프로바이더, 화면 위젯

> ⏸ **컨펌 포인트**: 동기화 완료 후 수정된 파일 목록을 요약하고
> "2단계(테스트 먼저 작성)로 계속 진행할까요?" 를 물어볼 것.

---

### 2단계: 🔴 테스트 먼저 작성 (TDD - Red Phase)

**구현 코드를 작성하기 전에 테스트를 먼저 작성한다.**
기능 폼(`.claude/feature-forms/<FEATURE>.md`)의 스펙을 기반으로
실패하는 테스트 파일을 생성한다.

**사용 스킬**: `refeco-testing`

**작성 순서**:
1. **Domain 테스트 먼저** (`test/features/<feature>/domain/`)
   - Entity 속성·getter 테스트: 계산 로직, 레이블 변환 등
   - UseCase 단위 테스트: Mock Repository로 격리, 비즈니스 규칙 검증
2. **Data 테스트** (`test/features/<feature>/data/`)
   - Repository 구현 테스트: `NativeDatabase.memory()` 사용
3. **Presentation 테스트** (`test/features/<feature>/presentation/`)
   - Provider 테스트: `ProviderContainer` 사용

**테스트 파일 위치 및 명명**:
```
test/
└── features/
    └── <feature>/
        ├── domain/
        │   ├── entities/       <entity>_test.dart
        │   └── usecases/       <usecase>_test.dart
        ├── data/
        │   └── repositories/   <repo>_impl_test.dart
        └── presentation/
            └── providers/      <provider>_test.dart
```

**이 단계에서 테스트는 컴파일 에러로 실패해도 괜찮다.**
인터페이스(시그니처)를 먼저 확정하는 것이 목적이다.

**테스트 실행 — 🔴 Red 확인**:
```bash
flutter test test/features/<feature>/
# 모든 테스트가 실패하거나 컴파일 에러 → 정상 (Red 상태)
```

> ⏸ **컨펌 포인트**: 작성한 테스트 파일 목록과 검증 항목을 요약하고
> "3단계(아키텍처 구현)로 진행할까요?" 를 물어볼 것.

---

### 3단계: 🟢 아키텍처 설계 및 구현 (TDD - Green Phase 시작)

> **자동 구현 경로 선택 시**: `feature-implementer` 에이전트를 실행하면 이 단계부터 10단계까지 자동 처리됩니다.
> 에이전트 완료 후 **마무리 단계(Feature Form 동기화)**로 바로 이동하세요.

2단계에서 작성한 테스트를 통과시키기 위해 최소한의 구조를 구현한다.

**사용 스킬**: `apply-architecture`, `flutter-architecture`

**규칙**:
- Feature-First 구조를 항상 유지할 것
- 각 레이어의 의존성 방향: `presentation` → `domain` ← `data`
- 인터페이스(추상 레포지토리)는 반드시 `domain/repositories/`에 위치
- 구현체는 `data/repositories/`에 위치
- **테스트가 요구하는 시그니처와 정확히 일치**하게 구현할 것

**코드 생성 실행**:
```bash
dart run build_runner build --delete-conflicting-outputs
```

**🟢 Green 확인**:
```bash
flutter test test/features/<feature>/domain/
# Domain 테스트가 통과해야 다음 단계로 이동
```

> ⏸ **컨펌 포인트**: 생성된 파일 목록과 구조를 요약해서 보여주고
> `flutter test` 결과를 첨부한 뒤 "4단계(데이터베이스)로 진행할까요?" 를 물어볼 것.

---

### 4단계: 🟢 데이터베이스 (Drift)

새 테이블이나 DAO를 추가하거나 DB 쿼리를 작성할 때 참조합니다.

**사용 스킬**: `flutter-drift`

**규칙**:
- 모든 테이블은 `database/tables/`에 정의
- DAO는 `database/daos/`에 위치, `AppDatabase`에 등록
- 웹 지원: `AppDatabase`에 `DriftWebOptions` 설정 필수 (이미 적용됨)
- 리액티브 쿼리는 `Stream<T>`로 노출, UI는 `ref.watch()`로 구독
- 스키마 변경 시 반드시 `schemaVersion` 증가 및 `onUpgrade` 마이그레이션 작성

**테이블 추가 후**:
```bash
dart run build_runner build --delete-conflicting-outputs
```

**🟢 Green 확인**:
```bash
flutter test test/features/<feature>/data/
# Repository 구현 테스트가 통과해야 다음 단계로 이동
```

> ⏸ **컨펌 포인트**: 추가/변경된 테이블·DAO를 요약하고
> `flutter test` 결과를 첨부한 뒤 "5단계(네비게이션)로 진행할까요?" 를 물어볼 것.
> DB 스키마 변경이 없으면 이 단계를 건너뛰되, 사용자에게 알릴 것.

---

### 5단계: 네비게이션 추가

새 화면을 라우터에 등록할 때 참조합니다.

**사용 스킬**: `flutter-navigation`

**규칙**:
- 라우터 설정: `core/router/app_router.dart`
- GoRouter만 사용 (named routes 사용 금지)
- 화면 이동: `context.go()` (탭 전환), `context.push()` (스택 추가)
- 경로 상수는 `core/router/route_paths.dart`에 정의
- StatefulShellRoute 브랜치에 화면 추가 시 `ScaffoldWithNavBar`의 `NavigationDestination`도 함께 업데이트

**라우터 코드 생성**:
```bash
dart run build_runner build --delete-conflicting-outputs
```

> ⏸ **컨펌 포인트**: 추가된 라우트 경로를 나열하고
> "6단계(상태 관리)로 진행할까요?" 를 물어볼 것.
> 새 라우트가 없으면 이 단계를 건너뛰되, 사용자에게 알릴 것.

---

### 6단계: 🟢 상태 관리 (Riverpod)

Provider를 추가하거나 수정할 때의 규칙입니다.

**규칙**:
- `@riverpod` 어노테이션 사용 (riverpod_annotation)
- 프로바이더는 각 피처의 `presentation/providers/` 에 위치
- DB 데이터: `Stream<T>` 프로바이더로 리액티브하게 유지
- 단일 책임: 하나의 프로바이더는 하나의 관심사만
- UI 이벤트 처리: `class XxxNotifier extends _$XxxNotifier`

**코드 생성 후 `.g.dart` 파일을 커밋에 포함**

**🟢 Green 확인**:
```bash
flutter test test/features/<feature>/presentation/
# Provider 테스트가 통과해야 다음 단계로 이동
```

> ⏸ **컨펌 포인트**: 추가/수정된 Provider 목록을 요약하고
> `flutter test` 결과를 첨부한 뒤 "7단계(UI 구현)로 진행할까요?" 를 물어볼 것.

---

### 7단계: 🟢 UI 구현

화면을 구현할 때 참조합니다.

**사용 스킬**: `flutter-adaptive-ui`

**규칙**:
- 반응형 레이아웃: `MediaQuery.sizeOf(context)` 또는 `LayoutBuilder` 사용
- 디바이스 타입 체크로 레이아웃 결정 금지 (창 크기 기준으로 결정)
- 브레이크포인트: Compact(<600px), Medium(600-840px), Expanded(840px+)
- 웹/데스크톱에서는 컨텐츠 최대 너비 제한 적용
- `ConsumerWidget` 또는 `ConsumerStatefulWidget` 사용

**🟢 Green 확인**:
```bash
flutter test test/features/<feature>/
# 피처 전체 테스트(유닛 + 위젯)가 통과해야 다음 단계로 이동
```

> ⏸ **컨펌 포인트**: 구현된 화면 목록과 주요 UI 변경사항을 요약하고
> `flutter test` 결과를 첨부한 뒤 "8단계(애니메이션)로 진행할까요?" 를 물어볼 것.
> 애니메이션이 불필요하면 건너뛰어도 되지만, 사용자에게 확인할 것.

---

### 8단계: 애니메이션

인터랙션 및 화면 전환 애니메이션을 추가할 때 참조합니다.

**사용 스킬**: `flutter-animations`

**선택 기준**:
- 단순 속성 변화 → `AnimatedContainer`, `AnimatedOpacity` 등 암시적 위젯
- 세밀한 제어 필요 → `AnimationController` + `AnimatedBuilder`
- 화면 간 공유 요소 → `Hero`
- 리스트 아이템 순차 등장 → Staggered Animation

**규칙**:
- `AnimationController`는 반드시 `dispose()` 에서 해제
- `setState()` 대신 `AnimatedBuilder`/`AnimatedWidget` 사용
- 접근성: `MediaQuery.disableAnimations` 존중

> ⏸ **컨펌 포인트**: 추가된 애니메이션을 요약하고
> "9단계(네트워킹)로 진행할까요?" 를 물어볼 것.
> 네트워킹이 불필요하면 10단계(전체 Green 확인)로 건너뛸지 확인할 것.

---

### 9단계: 🟢 네트워킹 (API 연동)

외부 API 연동이 필요할 때 참조합니다.

**사용 스킬**: `flutter-networking`

**규칙**:
- HTTP 클라이언트는 `core/` 또는 피처의 `data/` 레이어에 위치
- API 응답은 도메인 엔티티로 매핑 후 레포지토리를 통해 노출
- 대용량 JSON 파싱은 `compute()`로 백그라운드 처리
- 인증 토큰은 안전하게 저장 (flutter_secure_storage 권장)
- 에러는 `Failure` 타입으로 래핑

> ⏸ **컨펌 포인트**: 연동된 API 엔드포인트를 요약하고
> "10단계(전체 Green 확인 및 Refactor)로 진행할까요?" 를 물어볼 것.

---

### 10단계: 🔵 전체 Green 확인 및 Refactor

모든 구현이 끝난 뒤 전체 테스트를 통과시키고 코드를 정리한다.

**사용 스킬**: `refeco-testing`, `flutter-testing`

**테스트 피라미드 원칙**:
```
        [Integration Tests]   ← 소수, 중요 플로우만
       [Widget Tests]          ← 중간, 주요 UI 컴포넌트
[Unit Tests]                   ← 다수, 모든 비즈니스 로직
```

**🟢 전체 Green 확인**:
```bash
flutter test                           # 전체 단위/위젯 테스트
flutter test test/features/<feature>/  # 특정 피처만
flutter test --coverage                # 커버리지 리포트
```

**커버리지 기준**:
- Domain (entities, usecases): **90% 이상** 목표
- Data (repositories): **80% 이상** 목표
- Presentation (providers): **70% 이상** 목표

**🔵 Refactor 체크리스트**:
- [ ] 중복 코드 추출 (helper 함수, 공통 위젯)
- [ ] 메서드·클래스명이 의도를 명확히 드러내는가
- [ ] 테스트에서 드러난 설계 냄새(긴 파라미터 목록, God Object 등) 개선
- [ ] `flutter analyze` 경고 0건 확인
- Refactor 후 반드시 `flutter test`로 🟢 Green 재확인

**파일명 규칙**: `<대상파일명>_test.dart`

> ⏸ **컨펌 포인트**: 전체 테스트 통과 결과와 커버리지를 요약하고
> "11단계(국제화)로 진행할까요? 아니면 마무리할까요?" 를 물어볼 것.

---

### 11단계: 국제화 (필요 시)

다국어 지원이 필요할 때 참조합니다.

**사용 스킬**: `flutter-internationalization`

**설정**: gen-l10n 방식 사용
- ARB 파일: `lib/l10n/`
- 하드코딩된 한국어 문자열은 국제화 전까지 유지 (현재 단계)

> ⏸ **컨펌 포인트**: 국제화 완료 후, 또는 건너뛰기로 결정 후
> "마무리 단계(Feature Form 동기화)로 진행할까요?" 를 물어볼 것.

---

### 마무리 단계: Feature Form 동기화 ✅ 항상 실행

**모든 구현이 끝난 후 반드시 실행.** 국제화 단계를 건너뛰어도 이 단계는 항상 수행한다.

**대상 파일**: `.claude/feature-forms/<FEATURE>.md`

**업데이트 항목**:
1. **데이터 소스 테이블** — 새로 추가된 Provider, 도메인 모델 반영
2. **CRUD 정의 테이블** — 새로 구현된 READ/WRITE 작업 추가
3. **인터페이스 문구 테이블** — 추가된 UI 텍스트 반영
4. **화면 구성 섹션** — 새 위젯·섹션 구조 설명 추가
5. **새로고침 섹션** — invalidate 대상 Provider 목록 최신화
6. **구현 이력** — 날짜와 구현 내용 한 줄 기록 (없으면 섹션 추가)
7. **미구현 / 개선 필요 사항** — 완료된 항목 `[ ]` → `[x]` 체크, 새 미구현 항목 추가

**규칙**:
- 구현과 폼이 항상 일치해야 한다
- 미구현 항목이 새로 생기면 즉시 `[ ]`로 추가할 것
- 폼은 "현재 코드의 사양서" 역할이므로 과거 상태를 덮어쓰지 말고 이력을 남길 것

> ⏸ **컨펌 포인트**: 업데이트한 Feature Form 파일명과 주요 변경사항을 요약하고
> 사용자에게 확인받을 것.

---

## 코드 생성 명령어

모델/DB/라우터/프로바이더 변경 후 반드시 실행:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## 정적 분석

```bash
flutter analyze
```

## 웹 빌드

```bash
flutter build web
```

> **웹 필수 파일**: `web/sqlite3.wasm`, `web/drift_worker.js` (이미 포함됨)
> 이 파일들은 Drift 웹 지원에 필요하며, 삭제하지 말 것.

---

## 주의사항

- `*.g.dart`, `*.freezed.dart` 파일은 직접 수정 금지 (생성 파일)
- `AppDatabase`의 `schemaVersion`을 변경하면 반드시 `onUpgrade` 마이그레이션 작성
- `web/drift_worker.js`는 drift 버전 변경 시 재빌드 필요
- GoRouter의 `GlobalKey<NavigatorState>`는 앱 재시작 방지를 위해 top-level 변수로 유지
