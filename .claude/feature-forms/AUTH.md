# 기능 요구사항 폼 — 사용자 인증 & 계정 관리

---

## 기능명
사용자 인증 (Auth)

## 기능 설명
이메일 + 비밀번호 기반 로컬 회원가입·로그인·로그아웃·회원탈퇴 기능.
비밀번호는 SHA-256으로 해시하여 저장.
향후 Firebase Auth로 교체 가능하도록 **추상 `AuthRepository` 인터페이스**로 구현체 분리.
앱 시작 시 저장된 세션(SharedPreferences)을 복원하고, 미로그인 시 로그인 화면으로 리다이렉트.

신체 정보(성별·체중·키·BMI·나이) 및 건강 상태(질환·식이·알레르기)는 기존 **health_profile** 피처에서 계속 관리하며,
회원가입 완료 후 health_profile 첫 설정 화면으로 유도(온보딩).

---

## 데이터 모델

### AppUser (도메인 엔티티 — Freezed)

| 필드 | 타입 | 기본값 | 설명 |
|------|------|--------|------|
| id | String (UUID) | - | 고유 식별자 (향후 Firebase UID로 교체 가능) |
| email | String | - | 이메일 (로그인 키, 고유) |
| name | String | - | 표시 이름 |
| createdAt | DateTime | - | 가입일 |

> 비밀번호는 도메인 엔티티에 포함하지 않음. DB 계층에서만 `passwordHash` (SHA-256) 관리.

### AuthState (sealed 클래스)

```dart
sealed class AuthState {
  const AuthState();
}
class AuthInitial extends AuthState {}                          // 초기화 중
class AuthAuthenticated extends AuthState {
  final AppUser user;
}
class AuthUnauthenticated extends AuthState {}                  // 로그아웃 상태
```

---

## CRUD 정의

| 구분 | 화면/액션 | 설명 |
|------|-----------|------|
| CREATE | 회원가입 (`/auth/register`) | 이름 + 이메일 + 비밀번호 + 비밀번호 확인 입력 후 계정 생성 |
| READ | 자동 로그인 (앱 시작) | SharedPreferences에서 세션 복원 → `AuthAuthenticated` 전환 |
| READ | 사용자 프로필 (`/settings/profile`) | 이름·이메일·가입일 표시 |
| UPDATE | 이름 변경 | 프로필 화면 → 이름 수정 AlertDialog |
| UPDATE | 비밀번호 변경 | 현재 비밀번호 확인 후 새 비밀번호 저장 |
| DELETE | 회원 탈퇴 | 확인 다이얼로그 → 모든 로컬 데이터 삭제 → 로그아웃 |
| - | 로그아웃 | 세션 삭제 → `AuthUnauthenticated` 전환 → `/auth/login` 이동 |

---

## 화면 목록

| 화면명 | 경로 | 설명 |
|--------|------|------|
| LoginScreen | `/auth/login` | 이메일/비밀번호 입력. 회원가입 링크 포함. |
| RegisterScreen | `/auth/register` | 이름/이메일/비밀번호/비밀번호 확인 입력. |
| ProfileSettingsScreen | `/settings/profile` | 로그인 사용자 정보 표시. 이름 수정, 비밀번호 변경, 로그아웃, 탈퇴. |

---

## 네비게이션 흐름

```
앱 시작
  ├─ 세션 있음 → AuthAuthenticated → '/' (대시보드)
  └─ 세션 없음 → AuthUnauthenticated → '/auth/login'

로그인 성공 → '/' (대시보드)
  └─ 최초 로그인 (health_profile 없음) → '/health-profile' 온보딩 유도

회원가입 성공 → 자동 로그인 → '/health-profile' (온보딩)

로그아웃 → '/auth/login'
탈퇴 완료 → '/auth/login'
```

---

## 상태 관리 (Riverpod)

| Provider | 타입 | 설명 |
|----------|------|------|
| `authRepositoryProvider` | `AuthRepository` | 인증 레포지토리 (교체 포인트) |
| `authStateProvider` | `AuthState` | 현재 인증 상태 (초기화/인증됨/비인증) |
| `currentUserProvider` | `AppUser?` | 현재 로그인 사용자 (authState에서 파생) |
| `authNotifierProvider` | `AuthNotifier` | 회원가입/로그인/로그아웃/수정/탈퇴 액션 |

---

## 인터페이스 문구

| 위치 | 문구 | 수정 가능 여부 |
|------|------|---------------|
| 로그인 화면 제목 | `다시 만나서 반가워요` | ✅ 수정 가능 |
| 회원가입 화면 제목 | `ReFeco 시작하기` | ✅ 수정 가능 |
| 이름 입력 힌트 | `이름` | ✅ 수정 가능 |
| 이메일 입력 힌트 | `이메일 주소` | ✅ 수정 가능 |
| 비밀번호 입력 힌트 | `비밀번호 (8자 이상)` | ✅ 수정 가능 |
| 비밀번호 확인 힌트 | `비밀번호 확인` | ✅ 수정 가능 |
| 로그인 버튼 | `로그인` | ✅ 수정 가능 |
| 회원가입 버튼 | `계정 만들기` | ✅ 수정 가능 |
| 로그인 페이지 이동 링크 | `이미 계정이 있으신가요? 로그인` | ✅ 수정 가능 |
| 회원가입 페이지 이동 링크 | `계정이 없으신가요? 회원가입` | ✅ 수정 가능 |
| 로그아웃 버튼 | `로그아웃` | ✅ 수정 가능 |
| 로그아웃 확인 | `로그아웃 하시겠습니까?` | ✅ 수정 가능 |
| 탈퇴 버튼 | `회원 탈퇴` | ✅ 수정 가능 |
| 탈퇴 확인 | `정말로 탈퇴하시겠습니까? 모든 데이터가 삭제됩니다.` | ✅ 수정 가능 |
| 탈퇴 완료 | `계정이 삭제되었습니다.` | ✅ 수정 가능 |
| 오류 - 이메일 없음 | `등록된 이메일이 없습니다.` | ✅ 수정 가능 |
| 오류 - 비밀번호 불일치 | `비밀번호가 올바르지 않습니다.` | ✅ 수정 가능 |
| 오류 - 이메일 중복 | `이미 사용 중인 이메일입니다.` | ✅ 수정 가능 |
| 오류 - 비밀번호 확인 불일치 | `비밀번호가 일치하지 않습니다.` | ✅ 수정 가능 |
| 오류 - 비밀번호 8자 미만 | `비밀번호는 8자 이상이어야 합니다.` | ✅ 수정 가능 |
| 비밀번호 변경 완료 | `비밀번호가 변경되었습니다.` | ✅ 수정 가능 |
| 오류 - 현재 비밀번호 틀림 | `현재 비밀번호가 올바르지 않습니다.` | ✅ 수정 가능 |
| 이름 변경 완료 | `이름이 변경되었습니다.` | ✅ 수정 가능 |
| 온보딩 유도 제목 | `프로필을 설정해 볼까요?` | ✅ 수정 가능 |
| 온보딩 유도 설명 | `건강 정보를 입력하면 맞춤 영양 목표와 레시피를 추천받을 수 있어요.` | ✅ 수정 가능 |
| 온보딩 유도 버튼 | `프로필 설정하기` | ✅ 수정 가능 |
| 온보딩 유도 건너뛰기 | `나중에 하기` | ✅ 수정 가능 |

---

## 아키텍처 — Firebase 교체 포인트

```
AuthRepository (interface)
  ├─ LocalAuthRepositoryImpl    ← 현재 (Drift + SharedPreferences)
  └─ FirebaseAuthRepositoryImpl ← 향후 교체 (Firebase Auth SDK)
```

교체 시 변경 범위:
- `AuthRepositoryImpl` → `FirebaseAuthRepositoryImpl` (data 레이어만)
- `AppUser.id` → Firebase UID 그대로 사용
- 세션 관리: SharedPreferences → Firebase 자동 관리
- 패스워드 해시: 로컬 SHA-256 → Firebase 서버 처리

---

## 구현 이력

| 날짜 | 내용 |
|------|------|
| 초기 | - |
| 2026-02-18 | 전체 구현 완료 (로컬 인증 — Drift + SharedPreferences + crypto) |
| 2026-02-18 | 패키지 추가: crypto ^3.0.3, shared_preferences ^2.3.2 |
| 2026-02-18 | DB 테이블: UsersTable 추가, schemaVersion 2 → 3 마이그레이션 |
| 2026-02-18 | 도메인: AppUser (Freezed), AuthRepository 인터페이스 |
| 2026-02-18 | 데이터: LocalAuthRepositoryImpl (SHA-256 해시, UUID 세션) |
| 2026-02-18 | Riverpod: authNotifierProvider, currentUserProvider, authRepositoryProvider |
| 2026-02-18 | GoRouter: redirect 로직 추가, /auth/login, /auth/register, /settings/profile 라우트 |
| 2026-02-18 | UI: LoginScreen, RegisterScreen, ProfileSettingsScreen |
| 2026-02-18 | DashboardScreen AppBar에 계정 아이콘 추가 |

---

## 미구현 / 개선 필요 사항

- [x] 회원가입 / 로그인 / 로그아웃 (LocalAuthRepositoryImpl + Drift)
- [x] 세션 자동 복원 (SharedPreferences)
- [x] GoRouter redirect — 미인증 시 `/auth/login` 이동
- [x] 온보딩 유도 화면 (회원가입 후 health_profile 설정 유도)
- [x] 이름 변경 / 비밀번호 변경
- [x] 회원 탈퇴 (모든 로컬 데이터 삭제)
- [x] 내비게이션 바에 프로필/설정 탭 또는 AppBar 아이콘 추가
