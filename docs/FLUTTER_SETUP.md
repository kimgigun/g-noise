# Flutter 설치 및 실행 가이드

Flutter 초보자를 위한 설치부터 앱 실행까지 완벽 가이드입니다.

---

## 1. Flutter 설치

### macOS (Homebrew 사용 - 권장)

```bash
# Homebrew가 없다면 먼저 설치
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Flutter 설치
brew install --cask flutter

# 설치 확인
flutter --version
```

### macOS (수동 설치)

```bash
# 1. Flutter SDK 다운로드
cd ~
curl -O https://storage.googleapis.com/flutter_infra_release/releases/stable/macos/flutter_macos_arm64_3.38.7-stable.zip

# 2. 압축 해제
unzip flutter_macos_arm64_3.38.7-stable.zip

# 3. PATH 추가 (~/.zshrc 또는 ~/.bashrc에 추가)
echo 'export PATH="$HOME/flutter/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc

# 4. 확인
flutter --version
```

### Windows

1. [Flutter 공식 사이트](https://docs.flutter.dev/get-started/install/windows)에서 SDK 다운로드
2. `C:\src\flutter`에 압축 해제
3. 환경 변수 PATH에 `C:\src\flutter\bin` 추가
4. 명령 프롬프트에서 `flutter --version` 확인

---

## 2. 개발 환경 설정

### flutter doctor 실행

설치 후 필수로 실행하여 누락된 도구를 확인합니다.

```bash
flutter doctor
```

예시 출력:
```
Doctor summary:
[✓] Flutter (Channel stable, 3.38.7)
[✗] Android toolchain - develop for Android devices
[✗] Xcode - develop for iOS and macOS
[✓] Chrome - develop for the web
[✓] VS Code
```

### 플랫폼별 추가 설정

#### Android 개발 (Android Studio 필요)

```bash
# 1. Android Studio 설치
brew install --cask android-studio

# 2. Android Studio 실행 후:
#    - SDK Manager에서 Android SDK 설치
#    - AVD Manager에서 에뮬레이터 생성

# 3. 라이선스 동의
flutter doctor --android-licenses
```

#### iOS/macOS 개발 (Xcode 필요)

```bash
# 1. App Store에서 Xcode 설치

# 2. Xcode 명령줄 도구 설치
sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -runFirstLaunch

# 3. CocoaPods 설치
sudo gem install cocoapods
```

#### Web 개발 (Chrome만 있으면 됨)

```bash
# Chrome이 설치되어 있으면 바로 사용 가능
flutter devices
# Chrome (web) • chrome • web-javascript • Google Chrome
```

---

## 3. 프로젝트 실행하기

### 프로젝트 클론 및 의존성 설치

```bash
# 1. 프로젝트 클론
git clone https://github.com/kimgigun/g-noise.git
cd g-noise

# 2. 의존성 설치 (필수!)
flutter pub get
```

### 사용 가능한 디바이스 확인

```bash
flutter devices
```

출력 예시:
```
Found 3 connected devices:
  Pixel 7 (mobile)  • emulator-5554 • android-arm64  • Android 14
  macOS (desktop)   • macos         • darwin-arm64   • macOS 15.3
  Chrome (web)      • chrome        • web-javascript • Google Chrome
```

### 앱 실행

```bash
# Web (가장 쉬움 - Chrome만 있으면 됨)
flutter run -d chrome

# Android 에뮬레이터
flutter run -d android

# iOS 시뮬레이터 (Mac + Xcode 필요)
flutter run -d ios

# macOS 데스크톱 (Mac + Xcode 필요)
flutter run -d macos
```

---

## 4. 자주 사용하는 명령어

### 개발 중 명령어

```bash
# 앱 실행
flutter run

# 특정 디바이스에서 실행
flutter run -d chrome
flutter run -d android
flutter run -d ios

# 코드 분석 (문법 오류 확인)
flutter analyze

# 테스트 실행
flutter test

# 의존성 업데이트
flutter pub upgrade
```

### 실행 중 단축키 (터미널에서)

| 키 | 동작 |
|---|------|
| `r` | Hot reload (코드 변경 즉시 반영) |
| `R` | Hot restart (앱 재시작) |
| `q` | 앱 종료 |
| `h` | 도움말 보기 |

### 빌드 명령어

```bash
# Android APK 빌드
flutter build apk

# Android App Bundle (Play Store용)
flutter build appbundle

# iOS 빌드 (Mac 필요)
flutter build ios

# Web 빌드
flutter build web
```

---

## 5. IDE 설정 (VS Code 권장)

### VS Code 확장 설치

1. VS Code 실행
2. Extensions (Cmd+Shift+X) 열기
3. 다음 확장 설치:
   - **Flutter** (Dart Code)
   - **Dart** (Dart Code)

### 유용한 VS Code 단축키

| 단축키 | 동작 |
|--------|------|
| `F5` | 디버그 모드로 실행 |
| `Cmd+Shift+F5` | 디버그 재시작 |
| `Cmd+.` | Quick Fix (오류 자동 수정) |
| `Cmd+Shift+R` | 리팩토링 메뉴 |

---

## 6. 문제 해결

### "flutter: command not found"

```bash
# PATH 확인
echo $PATH

# Homebrew로 설치한 경우
export PATH="/opt/homebrew/bin:$PATH"

# 수동 설치한 경우
export PATH="$HOME/flutter/bin:$PATH"
```

### "No devices found"

```bash
# 디바이스 목록 확인
flutter devices

# Web으로 실행 (항상 가능)
flutter run -d chrome

# Android 에뮬레이터 시작
flutter emulators --launch <emulator_id>
```

### "pub get failed"

```bash
# 캐시 정리 후 재시도
flutter clean
flutter pub get
```

### Xcode 관련 오류 (macOS)

```bash
# Xcode 명령줄 도구 재설치
sudo xcode-select --install

# CocoaPods 재설치
sudo gem install cocoapods
cd ios && pod install && cd ..
```

---

## 7. 유용한 리소스

- [Flutter 공식 문서](https://docs.flutter.dev/)
- [Dart 언어 가이드](https://dart.dev/guides)
- [Flutter 위젯 카탈로그](https://docs.flutter.dev/ui/widgets)
- [pub.dev](https://pub.dev/) - Flutter 패키지 검색

---

## 빠른 시작 요약

```bash
# 1. Flutter 설치 (macOS)
brew install --cask flutter

# 2. 프로젝트 클론
git clone https://github.com/kimgigun/g-noise.git
cd g-noise

# 3. 의존성 설치
flutter pub get

# 4. 앱 실행 (Web)
flutter run -d chrome
```

5분이면 앱을 실행할 수 있습니다!
