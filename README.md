# G-Noise

백색소음/환경음 믹서 앱 MVP

## 실행 방법

### 사전 요구사항

- Flutter SDK (최신 stable 버전)
- Android Studio 또는 VS Code (Flutter 확장 포함)
- Android 에뮬레이터 또는 실제 기기

### 설치 및 실행

```bash
# 의존성 설치
flutter pub get

# 앱 실행
flutter run
```

### 코드 분석

```bash
flutter analyze
```

## 프로젝트 구조

```
lib/
├── main.dart                 # 앱 진입점
├── app/
│   ├── app.dart              # MaterialApp 설정
│   ├── router.dart           # go_router 네비게이션
│   └── theme.dart            # 앱 테마 (다크 모드)
├── domain/
│   └── models/
│       ├── track.dart        # 트랙 모델
│       └── preset.dart       # 프리셋 모델
├── data/
│   └── mock/
│       ├── mock_library.dart # 라이브러리 더미 데이터
│       └── mock_presets.dart # 프리셋 더미 데이터
├── state/
│   ├── player_controller.dart # 플레이어 상태 관리
│   └── providers.dart         # Riverpod providers
└── ui/
    ├── shell/
    │   └── tab_shell.dart    # 하단 탭 네비게이션
    ├── home/
    │   └── home_screen.dart  # 홈 화면
    ├── player/
    │   ├── player_screen.dart
    │   └── widgets/
    │       ├── track_tile.dart   # 트랙 타일
    │       └── timer_sheet.dart  # 타이머 바텀시트
    ├── presets/
    │   └── presets_screen.dart
    ├── library/
    │   └── library_screen.dart
    └── settings/
        ├── settings_screen.dart
        └── licenses_screen.dart
```

## 기능

### 현재 구현됨 (MVP)

- ✅ 4개 탭 네비게이션 (Home / Presets / Library / Settings)
- ✅ Quick Start 카드 4개 (Focus, Sleep, Calm, Meditate)
- ✅ 프리셋 선택 → 플레이어 화면 진입
- ✅ 트랙 추가/삭제/볼륨 조절 (UI + 상태)
- ✅ 타이머 설정 (15/30/45/60/90분 또는 OFF)
- ✅ 4트랙 제한 + SnackBar 안내
- ✅ 설정 토글 (더미 상태)

### 미구현 (향후 추가)

- ⬜ 실제 오디오 재생
- ⬜ 프리셋 저장/수정/삭제
- ⬜ 타이머 자동 종료
- ⬜ 백그라운드 재생
- ⬜ 알림 컨트롤

## 기술 스택

- **Flutter** (최신 stable)
- **Riverpod** - 상태 관리
- **go_router** - 선언적 라우팅
- **Material 3** - UI 디자인

## 라이선스

MIT License
