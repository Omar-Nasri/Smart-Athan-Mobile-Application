# Task Tracker

Statuses: **Not Started · In Progress · Under Review · Blocked · Completed**.
A task is *Completed* only when its PR is merged **and** its acceptance criteria are verified (CI green + reviewer check; device-only criteria verified on the owner's Redmi Note 8 Pro, Android 11). The *Verified* column records how.

Revision 2 (2026-12-02): re-planned for **Flutter + Kotlin**.

## 1. Development threads

| Thread | Name | Language | Owns | Starts after |
|---|---|---|---|---|
| PM | Project manager (this thread) | — | `docs/`, reviews, task register, integration, QA | — |
| T1 | Foundation & contract | Dart + Kotlin + CI | Flutter project, `core/*` (theme, l10n, router, drift schema, models), `pigeons/engine_api.dart`, `platform/background_engine.dart` + fake, Android Gradle/manifest skeleton, CI | Approval |
| T2 | Prayer times & location | Dart | `features/prayer_times/*` (calculator, location, cache, Home, location picker) | T1 merged |
| T3 | Audio library | Dart | `features/athan_sounds/*`, shared audio importer, preview player, alert-sound library data layer | T1 merged |
| T4 | Native Android engine | Kotlin | `android/…/engine/*`, manifest entries for receivers/service, `platform/android_background_engine.dart` | T1 merged |
| T5 | Alerts, planner & settings | Dart | `features/alerts/*`, `scheduling/*` (EventPlanner, ScheduleSync), `features/settings/*` (settings, onboarding, permissions UI) | T1 merged |

**What changed from revision 1:** all Kotlin work moved into **T4**, so one thread owns the whole native engine: alarms, receivers, reboot recovery, playback service, permissions and OEM handling. Playback moved there from T3, and the Settings/permissions UI moved to T5 because it is now Dart. The planner moved to T5 because it is Dart and depends on alerts. T3 is now Dart-only. Five development threads remain.

**Interfaces between threads:** T4 implements the Pigeon contract that T1 writes. T5 calls it only through `BackgroundEngine`. T2, T3 and T5 build against T1's fakes until the real implementations land.

## 2. Roadmap

| Phase | Content | Exit criterion |
|---|---|---|
| 1 Analysis | Requirements, open questions | Owner approves and answers remaining questions |
| 2 Architecture | ARCHITECTURE rev 2; T1 codifies schema, models, Pigeon contract | D-01…D-13 approved, T1 merged |
| 3 UI/UX | Theme and screen shell in T1, refined per feature | Owner reviews screenshots |
| 3b **Reliability spike** | T4-01…T4-05 first: Athan fires and plays on the Redmi with app swiped away and screen locked, and after reboot | Owner confirms on device **before** feature UI work goes deep |
| 4 Implementation | T2, T3, T4 (rest), T5 in parallel | All feature PRs merged, CI green |
| 5 Integration | Replace fakes, end-to-end wiring | Full flow on emulator |
| 6 Testing | Dart + Kotlin unit tests; emulators API 24/30/33/34/36; device checklist on Redmi | Device checklist signed off |
| 7 Delivery | README build/run guide, release APK, final docs | Owner acceptance |

## 3. Task register

| ID | Task | Thread | Depends on | Priority | Status | Acceptance criteria | Verified |
|---|---|---|---|---|---|---|---|
| PM-01 | Requirements, architecture, central docs (rev 1) | PM | — | P0 | Completed (superseded) | Owner reviewed; stack change requested | Owner review |
| PM-01b | Revised architecture for Flutter + Kotlin | PM | PM-01 | P0 | Under Review | Owner approves revision 2 | — |
| T1-01 | Flutter project, pinned Flutter version, `minSdk 24`, `targetSdk 36`, app id, flavors (debug/release) | T1 | PM-01b | P0 | Not Started | `flutter build apk --debug` succeeds in CI | — |
| T1-02 | Dependency audit for API 24 (every plugin + native lib) | T1 | T1-01 | P0 | Not Started | Table of versions and min SDKs in ARCHITECTURE §9; no plugin above 24 | — |
| T1-03 | CI: analyze, Dart tests, Kotlin unit tests, APK build, emulator smoke test on API 24 and 30 | T1 | T1-01 | P0 | Not Started | Runs on every PR, blocks on failure | — |
| T1-04 | Core models + drift schema (all tables, migrations, tests) | T1 | T1-01 | P0 | Not Started | Schema matches ARCHITECTURE §5; DAO tests pass | — |
| T1-05 | Pigeon contract `engine_api.dart` + generated code + `BackgroundEngine` interface + fake | T1 | T1-01 | P0 | Not Started | Matches ARCHITECTURE §8; compiles on both sides; Kotlin stub returns safe defaults | — |
| T1-06 | Theme, typography (Arabic font), shared widgets, light/dark | T1 | T1-01 | P0 | Not Started | Screenshots in PR, owner OK | — |
| T1-07 | Router shell, bottom navigation, placeholder screens, en/ar + RTL switch | T1 | T1-06 | P0 | Not Started | Arabic mirrors correctly | — |
| T1-08 | Riverpod providers for repositories with fakes | T1 | T1-04, T1-05 | P0 | Not Started | Feature threads can run screens on fakes | — |
| T4-01 | `ScheduleStore` (device-protected SQLite) + `EngineApiImpl.replacePlan` | T4 | T1-05 | P0 | Not Started | Same plan twice → identical store; Robolectric tests | — |
| T4-02 | `AlarmArmer` (next 20, diff, stable request codes, `setAlarmClock`, fallback when exact denied) | T4 | T4-01 | P0 | Not Started | No duplicates after repeated arming; API 24 and 34 emulator pass | — |
| T4-03 | `AlarmReceiver` + `PlaybackService` (ExoPlayer, foreground, Stop, focus, fade-in, max length, queue) | T4 | T4-02 | P0 | Not Started | Plays with screen locked and app swiped away on Redmi (Android 11) | — |
| T4-04 | `SoundPicker` (random, no immediate repeat, skips missing) + empty-folder notice + `fire_log` | T4 | T4-03 | P0 | Not Started | Unit tests for 0/1/N/missing files | — |
| T4-05 | `BootReceiver` / `SystemChangeReceiver` re-arm | T4 | T4-02 | P0 | Not Started | Reboot on Redmi restores alarms (with MIUI autostart on) | — |
| T4-06 | Permissions + OEM helpers (exact alarm, notifications, battery, MIUI autostart intents) | T4 | T1-05 | P0 | Not Started | Status correct on API 24, 30, 33, 34 emulators and Redmi | — |
| T4-07 | `SafetyNetWorker` + headless Dart refresh entry point | T4 | T4-02, T5-04 | P1 | Not Started | Plan refreshed with app closed (emulator); failure leaves old plan intact | — |
| T4-08 | `android_background_engine.dart` (real `BackgroundEngine` implementation) | T4 | T1-05 | P0 | Not Started | Replaces fake in release build | — |
| T2-01 | Umm Al-Qura calculator (`adhan` Dart) + Ramadan Isha +30 | T2 | T1-04 | P0 | Not Started | Unit tests match Aladhan `method=4` for Makkah, Riyadh, Cairo, London on 6+ dates incl. Ramadan, ±1 min | — |
| T2-02 | Location: GPS (coarse), city list, search, time zone | T2 | T1-08 | P0 | Not Started | Works with permission denied | — |
| T2-03 | Prayer-days cache (30 days) + refresh on date/location/tz change | T2 | T2-01, T2-02 | P0 | Not Started | Works offline after first run | — |
| T2-04 | Aladhan cross-check client | T2 | T2-03 | P2 | Not Started | Network failure never breaks UI | — |
| T2-05 | Home screen (Hijri + Gregorian, location, times, next prayer + countdown, Athan status, shortcuts) | T2 | T2-03, T1-07 | P0 | Not Started | Meets FR-E1 in both languages | — |
| T2-06 | Location picker screen | T2 | T2-02 | P1 | Not Started | Search + list + GPS | — |
| T3-01 | Audio importer (picker, copy, hash, duration, per-file errors) | T3 | T1-04 | P0 | Not Started | Multi-select; duplicates rejected; survives source deletion | — |
| T3-02 | Athan sounds repository | T3 | T3-01 | P0 | Not Started | CRUD tests | — |
| T3-03 | Alert-sound library repository (shared, reusable, delete blocked while in use) | T3 | T3-01 | P0 | Not Started | Tests | — |
| T3-04 | Preview player (`just_audio`) | T3 | T1-08 | P0 | Not Started | One preview at a time | — |
| T3-05 | Athan Sounds screen + folder detail (incl. "file missing" state) | T3 | T3-02, T3-04, T1-07 | P0 | Not Started | Meets FR-E2, FR-E3 | — |
| T5-01 | Alerts repository + validation | T5 | T1-04 | P0 | Not Started | Name, ≥1 day, 0–180 min, sound required | — |
| T5-02 | Alerts list screen | T5 | T5-01, T1-07 | P0 | Not Started | Meets FR-E4 | — |
| T5-03 | Add/Edit alert screen (sound pick/preview via T3) | T5 | T5-01, T3-03, T3-04 | P0 | Not Started | Meets FR-E5 | — |
| T5-04 | `EventPlanner` (30 days, weekday of trigger, Ramadan, empty folders) | T5 | T1-04 | P0 | Not Started | Unit tests incl. offsets across midnight and DST zone | — |
| T5-05 | `ScheduleSync` + all sync triggers | T5 | T5-04, T1-05 | P0 | Not Started | Every schedule-affecting change calls sync once | — |
| T5-06 | Settings screen + onboarding + permissions/background guide (incl. MIUI steps) | T5 | T1-07, T1-05 | P0 | Not Started | Meets FR-E6 | — |
| PM-02 | Review every PR and hand-off report | PM | T1–T5 | P0 | Not Started | Notes in DEVELOPMENT_LOG | — |
| PM-03 | Integration: real engine, remove fakes, end-to-end | PM | T2–T5 | P0 | Not Started | Full flow on emulator | — |
| PM-04 | Device test plan; owner runs it on the Redmi | PM + owner | PM-03 | P0 | Not Started | All NFR-1 scenarios pass | — |
| PM-05 | README build/install guide, release APK, final docs | PM | PM-04 | P0 | Not Started | Owner builds and installs from guide | — |

## 4. What goes first

1. **PM-01b**: owner approves revision 2.
2. **T1** (single thread): project, dependency audit for API 24, CI, schema, Pigeon contract, theme, router.
3. **T4-01 → T4-05 reliability spike** right after T1, tested on the Redmi. It proves the riskiest part (alarm fires and plays with the app closed, locked screen, after reboot, under MIUI) before most UI is built. Meanwhile **T2, T3, T5** start on fakes.
4. Rest of T4, T2, T3, T5 in parallel.
5. **PM-03 / PM-04** integration and device testing.
