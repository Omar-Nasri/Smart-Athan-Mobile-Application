# Development Log

Newest entries first. Each entry: date, thread, what changed, and whether it is implemented, tested, or verified on a device.

## 2026-12-02 — T1 Foundation thread

Owner approved revision 3 and started T1. Branch `claude/project-thread-qjikgm`, PR #3.

**Implemented (code written):**
- Flutter 3.50.1 project at the repository root; app id `com.smartathan` (debug `com.smartathan.debug`); minSdk 24, targetSdk/compileSdk 36; AGP 9.3.1, Kotlin 2.4.20, Gradle 9.5.0; release signing from a git-ignored `android/key.properties`.
- Pigeon contract v1 (`pigeons/engine_api.dart`) with generated Dart and Kotlin code. Kotlin `EngineApiImpl`: `handshake` and `requestEcho` complete; every scheduling, permission and playback call answers honestly until T4 (plans rejected with `accepted = false`, status "nothing stored", permissions "unknown", actions throw `unimplemented`).
- Dart `BackgroundEngine` interface, `AndroidBackgroundEngine` (thin Pigeon forwarding + event streams; owned by T4-08 from now on), `FakeBackgroundEngine`.
- drift database with all five tables from ARCHITECTURE §5, DAOs, foreign keys (alert sound delete is RESTRICTed while in use), CHECK constraints (0–180 min, ≥ 1 day), schema v1 dump in `drift_schemas/`.
- Core models, settings keys and a typed JSON settings store.
- Material 3 theme (green/teal + gold, light and dark), IBM Plex Sans Arabic bundled (OFL), geometric Home header, go_router shell with four tabs, en/ar ARB files, persisted language and theme, RTL.
- Riverpod providers for every shared interface from INTEGRATION_GUIDE §2.1, defaulting to in-memory fakes that start empty.
- Settings → Native engine diagnostics card (live handshake + echo).
- CI workflow; T4-11 Redmi test setup (`docs/device-tests/REDMI_RELIABILITY_TEST.md`); build and run guide (`docs/BUILD_AND_RUN.md`).

**Decisions made in T1:**
- `material_ui` package instead of the deprecated `package:flutter/material.dart` (deprecated since Flutter 3.47). go_router tab pages use `pageBuilder` so no legacy Material route is involved.
- Contract additions `handshake`, `requestEcho`/`onEcho`, `EngineInfo` and `FireLogEntry.playedPositionMs` (see ARCHITECTURE §8). No listed method changed.
- Contract enum values kept as strings (as designed) and shared through `pigeons/engine_constants.json`, tested on both sides.
- `android:allowBackup="false"` to avoid restoring database rows without their audio files.
- All §13 permissions declared in T1; T4 adds the components.

**Tested here (Linux cloud container):** `flutter analyze` clean; 34 Dart tests pass (models 8, database and settings 12, Pigeon bridge against a channel-level simulator incl. shared-constants check 9, app widget tests 5); 7 screenshots rendered.

**CI results (GitHub Actions, PR #3, commit 33ceba4):** analyze + 34 Dart tests pass; **debug APK builds** with AGP 9.3.1 and the APK manifest shows `minSdkVersion=24`, `targetSdkVersion=36`; **7/7 Kotlin unit tests pass**; **6/6 integration tests pass against the real Kotlin engine on Android emulators API 24 and API 30** (handshake, Kotlin → Dart echo, plan rejection, permissions, error mapping, full app launch with the real database).

**Problems found and fixed in CI:** a missing brace in `build.gradle.kts`; Pigeon 30 generates Kotlin `FlutterApi` methods as `suspend` functions, so `PigeonEventSink` now launches them on the main dispatcher and `kotlinx-coroutines-android` 1.10.2 is a direct dependency; the APK minSdk check now reads the manifest tree with `aapt2`.

**Not possible here:** the cloud environment blocks `dl.google.com`, so the Android SDK and Gradle plugin cannot be downloaded in this session. The APK build, Kotlin unit tests and emulator integration tests ran in GitHub Actions CI instead (results above). A private cloud environment `smart-athan-mobile-application` that allows only `dl.google.com` was created with the owner's approval for future threads.

**Verified on device:** nothing yet. The Redmi bridge check and T4-11 are for the owner.

## 2026-12-02 — PM thread (revision 3)

- Owner approved the Flutter + Kotlin direction with conditions and answered Q2–Q8.
- ARCHITECTURE: transactional `replacePlan` (validate → persist → arm → acknowledge, previous plan kept on failure); refresh on app open and relevant changes as the primary mechanism; expiry warnings at 7 and 3 days; exact-alarm denial/restore handling; mandatory private audio copies and storage usage; random pick in Kotlin at playback time; new §6.6 Athan/alert conflict rule (alert queued, skipped if > 10 min late, Athan interrupts alert); decisions D-14 to D-18; owner-confirmed decisions marked Approved.
- REQUIREMENTS: FR-A7 to A9, FR-B3, FR-B8, FR-B9, FR-C9, FR-D10, NFR-13 to NFR-16.
- TASK_TRACKER: milestones M1 core Athan then M2 custom alerts; new tasks T3-06 (storage), T4-09 (conflict queue), T4-10 (exact-alarm degraded mode, expiry notice), T4-11 (Redmi reliability test with the owner's six criteria).
- KNOWN_ISSUES: all questions answered; R-17 and R-02 updated; R-21 added.
- Status: **revision 3 ready for final approval.** No application code written.

## 2026-12-02 — PM thread (revision 2)

- Owner changed the stack to **Flutter (Dart) + Kotlin** with `minSdk 24`; test device Redmi Note 8 Pro, Android 11 (MIUI).
- Rewrote ARCHITECTURE.md: comparison with rev 1, Flutter/Kotlin split, Pigeon contract, 30-day plan handed to native, Kotlin-only fire path, API 24 feasibility, iOS path.
- Rewrote TASK_TRACKER.md: all Kotlin work moved into T4 (native engine); planner and settings moved to T5; T3 Dart-only; reliability spike on the Redmi added right after T1.
- Updated REQUIREMENTS (NFR-4, NFR-11, NFR-12), INTEGRATION_GUIDE (Dart interfaces, contract rules), KNOWN_ISSUES (Q1 answered, R-14 to R-20), PROJECT_OVERVIEW.
- Status: **revision 2 proposed, awaiting owner approval.** No application code written.

## 2026-12-02 — PM thread

- Reviewed the project brief and the project-manager brief.
- Wrote the central documents: PROJECT_OVERVIEW, REQUIREMENTS, ARCHITECTURE, TASK_TRACKER, INTEGRATION_GUIDE, KNOWN_ISSUES, DEVELOPMENT_LOG.
- Proposed: native Android (Kotlin, Compose), single module with feature packages, Room + DataStore, Umm Al-Qura computed on device with Aladhan `method=4` cross-check, `setAlarmClock()` exact alarms with an idempotent diff scheduler, Media3 playback in a `mediaPlayback` foreground service.
- Proposed 5 development threads (T1 foundation, then T2 prayer times, T3 audio, T4 scheduling, T5 custom alerts in parallel) plus integration and QA in the PM thread.
- Status: **proposal, awaiting owner approval.** No application code written.
