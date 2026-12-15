# SNOWTRACK

Offline-first Flutter application for recording snowboard sessions. The first
delivery focuses on an explicit GPS session lifecycle and local persistence.

## Contributing

Please follow our [Code of Conduct](./CODE_OF_CONDUCT.md). Use the
[GitHub issue forms](https://github.com/StrakarCe/SnowTracker/issues/new/choose)
to report a bug or suggest a feature. When submitting a pull request, use the
template to explain what changed and how you tested it.

## Requirements

- Flutter 3.50.3 (Dart 3.14.3); the version is recorded in `.flutter-version`.
- Android Studio/Android SDK for Android builds, or Xcode on macOS for iOS.
- A physical device with location services for background tracking validation.

## Setup

```sh
flutter pub get
dart run build_runner build
flutter analyze --fatal-infos
flutter test --reporter expanded
flutter run
```

The Android foreground service displays an ongoing notification while tracking.
The app requires location access set to **Always** before starting, and iOS
requires the user to allow background location. If permission is insufficient,
the app explains the requirement and offers the relevant system settings.

## CI

GitHub Actions runs formatting, static analysis, tests, and an Android release
APK build. A macOS workflow separately builds an **unsigned** iOS application;
it does not produce a signed IPA or configure TestFlight.

### Codemagic

After committing and pushing [codemagic.yaml](./codemagic.yaml), open SnowTracker
in Codemagic, choose **Start new build**, and select the branch and workflow.
Both workflows generate Drift sources, run static analysis, and run tests before
building:

- **Android - Test APK** produces `app-release.apk`, signed with a debug key for
  device testing, not for Google Play.
- **iOS - Unsigned build** produces `SnowTrack-unsigned.zip`, containing
  `Runner.app`. It is not installable on an iPhone and cannot be sent to
  TestFlight. A signed IPA requires Apple signing to be configured separately.

The workflows are manual and do not publish to any store.

## Current boundaries

- Session lifecycle is manual: start, pause, resume, and finish.
- Sessions and raw GPS samples are stored locally in SQLite through Drift.
- No cloud account, Supabase integration, upload pipeline, or derived ride
  metrics are included yet.
- Background behavior depends on OS and device power policies. CI and simulator
  tests do not establish screen-locked reliability; validate on real devices.
- iOS signing, distribution, and release credentials are intentionally not
  configured.

See [docs/architecture.md](docs/architecture.md) for the architecture and
integration boundaries.
