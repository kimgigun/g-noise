# G-Noise 프로젝트 구조

Flutter 프로젝트의 폴더 구조와 각 파일의 역할을 설명합니다.

---

## 전체 구조

```
g-noise/
├── lib/                    # 메인 소스 코드 (여기서 개발!)
│   ├── main.dart           # 앱 진입점
│   ├── app/                # 앱 설정
│   ├── domain/             # 도메인 모델
│   ├── data/               # 데이터 (더미/API)
│   ├── state/              # 상태 관리
│   └── ui/                 # UI 화면들
├── android/                # Android 플랫폼 코드
├── ios/                    # iOS 플랫폼 코드
├── macos/                  # macOS 플랫폼 코드
├── web/                    # Web 플랫폼 코드
├── test/                   # 테스트 코드
├── pubspec.yaml            # 의존성 설정 (package.json 같은 것)
└── docs/                   # 문서
```

---

## lib/ 폴더 상세 구조

### app/ - 앱 설정

```
lib/app/
├── app.dart         # MaterialApp 설정 (앱의 루트 위젯)
├── router.dart      # 화면 네비게이션 설정 (go_router)
└── theme.dart       # 앱 테마 (색상, 폰트, 스타일)
```

### domain/models/ - 데이터 모델

```
lib/domain/models/
├── track.dart       # 트랙 모델 (id, name, category, volume)
└── preset.dart      # 프리셋 모델 (id, name, tracks[], isBuiltIn)
```

**특징**: Flutter import 없이 순수 Dart로 작성 (테스트 용이)

### data/mock/ - 더미 데이터

```
lib/data/mock/
├── mock_library.dart    # 라이브러리 트랙들 (13개 사운드)
└── mock_presets.dart    # 기본 프리셋 (Focus, Sleep, Calm, Meditate)
```

### state/ - 상태 관리 (Riverpod)

```
lib/state/
├── player_controller.dart   # 플레이어 상태 & 로직
├── settings_controller.dart # 설정 상태 & 로직
└── providers.dart           # Riverpod Provider 정의
```

**PlayerController 주요 메서드**:
- `togglePlay()` - 재생/일시정지
- `setTimer(minutes)` - 타이머 설정
- `addTrack(track)` - 트랙 추가 (최대 4개 제한)
- `removeTrack(trackId)` - 트랙 삭제
- `setTrackVolume(trackId, volume)` - 볼륨 조절
- `stop()` - 정지 (모든 트랙 제거)

### ui/ - 화면 위젯

```
lib/ui/
├── mixer/
│   └── mixer_screen.dart    # 메인 믹서 화면 (사운드 그리드 + 컨트롤바)
├── player/
│   └── widgets/
│       └── timer_sheet.dart # 타이머 바텀시트
└── settings/
    ├── settings_screen.dart # 설정 화면
    └── licenses_screen.dart # 오픈소스 라이선스
```

---

## 주요 파일 설명

### pubspec.yaml

프로젝트 설정 및 의존성 관리 파일 (Node.js의 package.json과 유사)

```yaml
name: g_noise                    # 프로젝트 이름
version: 1.0.0+1                 # 버전

dependencies:                    # 사용하는 패키지
  flutter_riverpod: ^2.4.9       # 상태 관리
  go_router: ^13.0.0             # 라우팅
  cupertino_icons: ^1.0.6        # iOS 스타일 아이콘

dev_dependencies:                # 개발용 패키지
  flutter_lints: ^3.0.1          # 코드 스타일 검사
```

### main.dart

앱의 시작점

```dart
void main() {
  runApp(
    ProviderScope(        // Riverpod 상태 관리 래퍼
      child: GNoiseApp(),  // 메인 앱 위젯
    ),
  );
}
```

### analysis_options.yaml

코드 스타일 규칙 설정

---

## 플랫폼 폴더

| 폴더 | 설명 | 언제 수정? |
|------|------|----------|
| `android/` | Android 네이티브 설정 | 권한, 아이콘, 패키지명 변경 시 |
| `ios/` | iOS 네이티브 설정 | 권한, 아이콘, 번들 ID 변경 시 |
| `macos/` | macOS 데스크톱 설정 | 데스크톱 앱 설정 시 |
| `web/` | 웹 앱 설정 | favicon, index.html 수정 시 |

**참고**: 대부분의 개발은 `lib/` 폴더에서만 진행합니다.

---

## 화면 흐름

```
┌─────────────────────────────────────────────────────────────┐
│                        MixerScreen                          │
│  ┌───────────────────────────────────────────────────────┐  │
│  │                    Sound Grid                          │  │
│  │  ┌─────────────────────────────────────────────────┐  │  │
│  │  │  Noise Section                                   │  │  │
│  │  │  [White] [Pink] [Brown]                          │  │  │
│  │  └─────────────────────────────────────────────────┘  │  │
│  │  ┌─────────────────────────────────────────────────┐  │  │
│  │  │  Ambience Section                                │  │  │
│  │  │  [Rain] [Wind] [Waves] [Forest] [Fire] ...       │  │  │
│  │  └─────────────────────────────────────────────────┘  │  │
│  └───────────────────────────────────────────────────────┘  │
│  ┌───────────────────────────────────────────────────────┐  │
│  │              Bottom Control Bar                       │  │
│  │         [Stop]    [▶ Play]    [Timer]                │  │
│  └───────────────────────────────────────────────────────┘  │
└─────────────────────────────────────────────────────────────┘
         │                                    │
         │ Settings 버튼                      │ Timer 버튼
         ▼                                    ▼
   SettingsScreen                       TimerSheet
         │                              (바텀시트)
         ▼
   LicensesScreen
```

---

## 상태 관리 흐름 (Riverpod)

```
┌──────────────┐     ┌──────────────────┐     ┌──────────────┐
│     UI       │────▶│ PlayerController │────▶│ PlayerState  │
│  (Widget)    │     │   (Notifier)     │     │   (State)    │
└──────────────┘     └──────────────────┘     └──────────────┘
       │                      │                      │
       │ ref.watch()          │ state = ...          │
       │◀─────────────────────┴──────────────────────┘
       │
       ▼
   자동 리빌드
```

**예시**:
```dart
// 상태 읽기 (변경 시 자동 리빌드)
final playerState = ref.watch(playerProvider);

// 액션 실행 (상태 변경)
ref.read(playerProvider.notifier).togglePlay();
```

---

## 파일 수정 가이드

| 하고 싶은 것 | 수정할 파일 |
|------------|-----------|
| 새 사운드 추가 | `lib/data/mock/mock_library.dart` |
| 색상 변경 | `lib/app/theme.dart` |
| 새 화면 추가 | `lib/ui/새폴더/새화면.dart` + `router.dart` |
| 플레이어 로직 수정 | `lib/state/player_controller.dart` |
| 설정 항목 추가 | `lib/state/settings_controller.dart` + `settings_screen.dart` |
| 패키지 추가 | `pubspec.yaml` → `flutter pub get` |

---

## MixerScreen 주요 기능

### 사운드 그리드
- **탭**: 사운드 on/off 토글
- **슬라이더**: 활성화된 사운드의 볼륨 조절 (0.0 ~ 1.0)
- **최대 4개**: 동시에 4개까지 사운드 믹싱 가능

### 하단 컨트롤 바
- **Stop**: 모든 사운드 정지
- **Play/Pause**: 재생/일시정지 토글
- **Timer**: 15/30/45/60/90분 타이머 설정

### 설정 화면 (Settings)
- Auto-load last preset: 마지막 상태 자동 복원
- Pause on unplug: 이어폰 분리 시 자동 일시정지
- Timer ends: 타이머 종료 시 동작 설정
