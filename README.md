# Smart-Athan-Mobile-Application
a complete mobile application dedicated to managing Athan (Adhan) sounds, automatically playing Athan at the correct prayer times, and allowing users to create custom sound alerts associated with prayer times.

## Project documentation

Smart Athan is built with Flutter (Dart) for the UI and a native Kotlin engine for alarms and playback. It supports Android 7.0 (API 24) and newer.

The plan and architecture live in [`docs/`](docs/PROJECT_OVERVIEW.md):
overview, requirements, architecture, task tracker, integration guide, known issues and development log.
**Build and run:** see [`docs/BUILD_AND_RUN.md`](docs/BUILD_AND_RUN.md) (Windows + Redmi Note 8 Pro). Quick start with Flutter 3.50.1 installed:

```sh
flutter pub get
flutter run
```

Project layout: `lib/` Flutter app, `android/app/src/main/kotlin/com/smartathan/` native engine, `pigeons/` Dart ↔ Kotlin contract, `test/` and `integration_test/` tests, `docs/` plan and guides.
