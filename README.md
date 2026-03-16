# ReFeco 🥦

냉장고 식재료 관리부터 레시피 추천, 식단 플랜, 영양 리포트, 건강 상태 관리까지 — 한국인 식생활에 최적화된 Flutter 앱입니다.

---

## 주요 기능

| 기능 | 설명 |
|------|------|
| **냉장고 관리** | 식재료 추가/삭제, 유통기한 알림, 잔여량 추적 |
| **레시피 추천** | 냉장고 재료 기반 레시피 추천, 재료 매칭률 표시 |
| **식단 플랜** | 주간 식단 자동 생성, 영양 균형 최적화 알고리즘 |
| **영양 리포트** | 일/주간 영양소 섭취 분석, 한국인 영양소 섭취기준(KDRIs) 대비 |
| **건강 프로필** | 개인 건강 정보 및 질환별 식이 제한 관리 |
| **예산 관리** | 식재료 가격 추적 (KAMIS 소매가 기준) |
| **쇼핑 목록** | 부족 식재료 자동 쇼핑 목록 생성 |

---

## 기술 스택

- **프레임워크**: Flutter (Web · Android · iOS)
- **상태관리**: [Riverpod](https://riverpod.dev) (riverpod_annotation + 코드 생성)
- **로컬 DB**: [Drift](https://drift.simonbinder.eu) (SQLite) + drift_flutter
- **라우팅**: [GoRouter](https://pub.dev/packages/go_router)
- **불변 모델**: [Freezed](https://pub.dev/packages/freezed)
- **차트**: [fl_chart](https://pub.dev/packages/fl_chart)

---

## 프로젝트 구조

Feature-First 아키텍처를 따릅니다.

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
│   ├── fridge/         # 냉장고 관리
│   ├── recipe/         # 레시피 추천
│   ├── meal_plan/      # 식단 플랜
│   ├── nutrition/      # 영양 리포트
│   ├── health_profile/ # 건강 프로필
│   ├── dashboard/      # 대시보드
│   ├── budget/         # 예산 관리
│   ├── shopping_list/  # 쇼핑 목록
│   └── auth/           # 인증
└── main.dart
```

각 feature는 `data / domain / presentation` 레이어로 분리됩니다.

```
features/<feature>/
├── data/
│   └── repositories/   # 레포지토리 구현체
├── domain/
│   ├── entities/       # Freezed 불변 모델
│   ├── repositories/   # 레포지토리 인터페이스
│   └── usecases/       # 비즈니스 로직
└── presentation/
    ├── providers/      # Riverpod 프로바이더
    └── screens/        # UI 화면
```

---

## 시작하기

### 요구사항

- Flutter SDK `^3.8.1`
- Dart SDK `^3.8.1`

### 설치 및 실행

```bash
# 의존성 설치
flutter pub get

# 코드 생성 (Drift, Riverpod, Freezed)
dart run build_runner build --delete-conflicting-outputs

# 앱 실행
flutter run

# 웹 실행
flutter run -d chrome
```

### 빌드

```bash
# 웹 빌드
flutter build web

# Android 빌드
flutter build apk

# iOS 빌드
flutter build ios
```

---

## 테스트

TDD(Test-Driven Development) 방식으로 개발됩니다.

```bash
# 전체 테스트 실행
flutter test

# 특정 feature 테스트
flutter test test/features/<feature>/

# 커버리지 리포트
flutter test --coverage
```

**커버리지 목표**

| 레이어 | 목표 |
|--------|------|
| Domain (entities, usecases) | 90% 이상 |
| Data (repositories) | 80% 이상 |
| Presentation (providers) | 70% 이상 |

---

## 데이터 소스

- **식재료 데이터**: `assets/data/ingredients.json` (250여 개 식재료, 영양 정보 포함)
- **레시피 데이터**: `assets/data/recipes.json`
- **영양소 섭취기준**: `assets/data/korean_dri.json` (2020 한국인 영양소 섭취기준)
- **질환별 식이 가이드라인**: `assets/data/disease_diet_guidelines.json`
- **식재료 가격**: `assets/data/ingredient_prices.json` (KAMIS 소매가 기준)

---

## 웹 지원 관련

Drift 웹 지원에 필요한 파일이 포함되어 있습니다.

```
web/
├── sqlite3.wasm       # SQLite WebAssembly 바이너리
└── drift_worker.js    # Drift 웹 워커
```

> drift 버전 변경 시 `drift_worker.js`를 재빌드해야 합니다.

---

## 코드 생성

모델·DB·라우터·프로바이더 변경 후 반드시 실행합니다.

```bash
dart run build_runner build --delete-conflicting-outputs
```

생성되는 파일: `*.g.dart`, `*.freezed.dart` (직접 수정 금지)

---

## 정적 분석

```bash
flutter analyze
```
