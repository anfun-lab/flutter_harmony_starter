# flutter_harmony_starter

A Flutter + HarmonyOS (OpenHarmony) starter template with Riverpod-based architecture, routing, networking, serialization, localization, and common app foundations for scalable projects.

## Overview

- Project name: `flutter_harmony_starter`
- Stack: Flutter, Hooks Riverpod, GoRouter, Dio, Retrofit, Freezed, Drift
- Targets: Android / iOS / HarmonyOS

## Quick Start

### 1) Install dependencies

```bash
flutter pub get
```

### 2) Generate code

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3) Run app

```bash
flutter run
```

## Useful Commands

### Generate i18n keys

```bash
easy_localization:generate -S "assets/translations" -O "lib/generated" -o "locale_keys.g.dart" -f keys
```

### Run lint checks

```bash
dart run custom_lint
```

## Project Structure (Simplified)

```text
lib/
  core/         # theme, constants, DI, router, services
  data/         # models and data layer
  features/     # business modules
  shared/       # shared providers / utils / widgets
```

## Paid Technical Support

I provide **paid technical consulting** for:

- Performance tuning and issue troubleshooting
- HarmonyOS (OpenHarmony) plugin adaptation and migration
- Compatibility assessment and retrofit plans for existing Flutter projects

Feel free to contact me first via Issue or email to discuss scope and timeline.

## Buy Me a Coffee ☕

If this project helps you, your support is appreciated.

### WeChat Pay QR

![WeChat Pay QR](doc/wechat_qr.jpeg)

### Alipay QR

![Alipay QR](doc/alipay_qr.jpeg)
