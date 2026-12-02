# Task Tracker

Statuses: **Not Started · In Progress · Under Review · Blocked · Completed**.
A task is *Completed* only when its PR is merged **and** its acceptance criteria are verified (CI green + reviewer check; device-only criteria verified on the owner's Redmi Note 8 Pro, Android 11). The *Verified* column records how.

Revision 3 (2026-12-02): **Flutter + Kotlin**, owner's approval conditions included, milestones re-ordered as **M1 core Athan → M2 custom alerts** (Q4).

## 1. Development threads

| Thread | Name | Language | Owns | Starts after |
|---|---|---|---|---|
| PM | Project manager (this thread) | — | `docs/`, reviews, task register, integration, QA | — |
| T1 | Foundation & contract | Dart + Kotlin + CI | Flutter project, `core/*` (theme, l10n, router, drift schema, models), `pigeons/engine_api.dart`, `platform/background_engine.dart` + fake, Android Gradle/manifest skeleton, CI | Approval |
| T2 | Prayer times & location | Dart | `features/prayer_times/*` (calculator, location, cache, Home, location picker) | T1 merged |
| T3 | Audio library | Dart | `features/athan_sounds/*`, shared audio importer, preview player, alert-sound library data layer | T1 merged |
| T4 | Native Android engine | Kotlin | `android/…/engine/*`, manifest entries for receivers/service, `platform/android_background_engine.dart` | T1 merged |
| T5 | Planner, settings & alerts | Dart | `scheduling/*` (EventPlanner, ScheduleSync) and `features/settings/*` (settings, onboarding, permissions UI, storage view) in M1; `features/alerts/*` in M2 | T1 merged |

**What changed from revision 1:** all Kotlin work moved into **T4**, so one thread owns the whole native engine: alarms, receivers, reboot recovery, playback service, permissions and OEM handling. Playback moved there from T3, and the Settings/permissions UI moved to T5 because it is now Dart. The planner moved to T5 because it is Dart and depends on alerts. T3 is now Dart-only. Five development threads remain.

**Interfaces between threads:** T4 implements the Pigeon contract that T1 writes. T5 calls it only through `BackgroundEngine`. T2, T3 and T5 build against T1's fakes until the real implementations land.

## 2. Roadmap

| Phase | Content | Exit criterion |
|---|---|---|
| 1 Analysis | Requirements, open questions | Owner approves and answers remaining questions |
| 2 Architecture | ARCHITECTURE rev 2; T1 codifies schema, models, Pigeon contract | D-01…D-13 approved, T1 merged |
| 3 UI/UX | Theme and screen shell in T1, refined per feature | Owner reviews screenshots |
| 3b **Reliability test (T4-11)** | Right after T1: real-device test on the Redmi (see T4-11 criteria) | Owner confirms every criterion on the device **before** full feature work starts |
| 4a **M1: Core Athan** | Prayer times + Home (T2), Athan folders, import, preview, storage (T3), full native engine (T4), planner, sync, settings (T5-04…T5-06) | Athan plays automatically at all five prayers from imported files, on the Redmi |
| 4b **M2: Custom alerts** | Alert-sound library (T3-03), alerts data and screens (T5-01…T5-03), planner alert events, conflict queue (T4-09) | Alerts play before/after Athan on selected days, conflicts follow ARCHITECTURE §6.6 |
| 5 Integration | Replace fakes, end-to-end wiring | Full flow on emulator |
| 6 Testing | Dart + Kotlin unit tests; emulators API 24/30/33/34/36; device checklist on Redmi | Device checklist signed off |
| 7 Delivery | README build/run guide, release APK, final docs | Owner acceptance |

## 3. Task register

| ID | Task | Thread | Depends on | Priority | Status | Acceptance criteria | Verified |
|---|---|---|---|---|---|---|---|
| PM-01 | Requirements, architecture, central docs (rev 1) | PM | — | P0 | Completed (superseded) | Owner reviewed; stack change requested | Owner review |
| PM-01b | Revised architecture for Flutter + Kotlin (rev 2) | PM | PM-01 | P0 | Completed | Owner approved direction with conditions | Owner review 2026-12-02 |
| PM-01c | Fold approval conditions and Q2–Q8 into all docs (rev 3) | PM | PM-01b | P0 | Completed | Owner gives final approval | — |
| T1-01 | Flutter project "Smart Athan", pinned Flutter version, `minSdk 24`, `targetSdk 36`, app id, flavors (debug/release) | T1 | PM-01c | P0 | Under Review | `flutter build apk --debug` succeeds in CI | CI: debug APK builds (PR #3) |
| T1-02 | Dependency audit for API 24 (every plugin + native lib) | T1 | T1-01 | P0 | Under Review | Table of versions and min SDKs in ARCHITECTURE §9; no plugin above 24 | Audit table in ARCHITECTURE §9; CI: APK manifest minSdk 24, target 36 |
| T1-03 | CI: analyze, Dart tests, Kotlin unit tests, APK build, emulator smoke test on API 24 and 30 | T1 | T1-01 | P0 | Under Review | Runs on every PR, blocks on failure | CI green on PR #3 (4 jobs); branch protection to be enabled by owner |
| T1-04 | Core models + drift schema (all tables, migrations, tests) | T1 | T1-01 | P0 | Under Review | Schema matches ARCHITECTURE §5; DAO tests pass | Local: 12 DAO/schema tests pass |
| T1-05 | Pigeon contract `engine_api.dart` + generated code + `BackgroundEngine` interface + fake | T1 | T1-01 | P0 | Under Review | Matches ARCHITECTURE §8; compiles on both sides; Kotlin stub returns safe defaults | 9 Dart bridge tests, 7 Kotlin unit tests, 6 real-bridge tests on API 24 + 30 emulators pass |
| T1-06 | Theme, typography (Arabic font), shared widgets, light/dark | T1 | T1-01 | P0 | Under Review | Screenshots in PR, owner OK | Screenshots in docs/screenshots/t1/; awaiting owner OK |
| T1-07 | Router shell, bottom navigation, placeholder screens, en/ar + RTL switch | T1 | T1-06 | P0 | Under Review | Arabic mirrors correctly | Local: widget tests for tabs and Arabic RTL pass |
| T1-08 | Riverpod providers for repositories with fakes | T1 | T1-04, T1-05 | P0 | Under Review | Feature threads can run screens on fakes | Providers + fakes in lib/fakes; covered by widget tests |
| T4-01 | `ScheduleStore` (device-protected SQLite) + transactional `EngineApiImpl.replacePlan` (validate → persist in one transaction → arm → `PlanResult`) | T4 | T1-05 | P0 | Not Started | Tests: invalid plan rejected and old plan intact; crash mid-write rolls back; same version twice is a no-op; success acknowledged only after commit | — |
| T4-02 | `AlarmArmer` (next 20, diff, stable request codes, `setAlarmClock`, fallback when exact denied) | T4 | T4-01 | P0 | Not Started | No duplicates after repeated arming; API 24 and 34 emulator pass | — |
| T4-03 | `AlarmReceiver` + `PlaybackService` (ExoPlayer, foreground, full-length play, Stop, focus, fade-in, optional max length) | T4 | T4-02 | P0 | Not Started | Plays with screen locked and app swiped away on Redmi (Android 11) | — |
| T4-04 | `SoundPicker` at playback time (random, no consecutive repeat with 2+ files, skips missing) + empty-folder notice + `fire_log` | T4 | T4-03 | P0 | Not Started | Unit tests for 0/1/2/N/missing files; 1,000 picks with 3 files never repeat consecutively | — |
| T4-05 | `BootReceiver` / `SystemChangeReceiver` re-arm | T4 | T4-02 | P0 | Not Started | Reboot on Redmi restores alarms (with MIUI autostart on) | — |
| T4-06 | Permissions + OEM helpers (exact alarm, notifications, battery, MIUI autostart intents) | T4 | T1-05 | P0 | Not Started | Status correct on API 24, 30, 33, 34 emulators and Redmi | — |
| T4-07 | `SafetyNetWorker` + headless Dart refresh entry point | T4 | T4-02, T5-04 | P1 | Not Started | Plan refreshed with app closed (emulator); failure leaves old plan intact | — |
| T4-08 | `android_background_engine.dart` (real `BackgroundEngine` implementation) | T4 | T1-05 | P0 | Not Started | Replaces fake in release build | — |
| T4-09 | Conflict queue in `PlaybackService` (Athan priority, alert queued, skip after 10 min, Athan interrupts alert) — M2 | T4 | T4-03 | P0 | Not Started | Unit tests for every row of ARCHITECTURE §6.6 | — |
| T4-10 | Exact-alarm degraded mode + restore, expiry notification (< 3 days) | T4 | T4-02 | P0 | Not Started | API 31+ emulator: revoke → inexact + warning; grant → exact re-armed | — |
| T4-11 | **Real-device reliability test on the Redmi** (debug test screen + checklist) | T4 + owner | T4-01…T4-06, T4-10 | P0 | Not Started (setup prepared in T1: docs/device-tests/REDMI_RELIABILITY_TEST.md) | On Redmi Note 8 Pro / Android 11: (1) fires with app closed (swiped from recents); (2) fires with screen locked; (3) restored after reboot; (4) **audio actually plays**, confirmed by ear and by `fire_log` outcome `played` with playback position > 0; (5) exact-alarm denial and restoration handled (Android 11 has no such permission, so verified on an API 31+ emulator, with the Redmi confirming the normal path); (6) MIUI Autostart and battery guidance shown and its links open the right settings | — |
| T2-01 | Umm Al-Qura calculator (`adhan` Dart) + Ramadan Isha +30 | T2 | T1-04 | P0 | Not Started | Unit tests match Aladhan `method=4` for Makkah, Riyadh, Cairo, London on 6+ dates incl. Ramadan, ±1 min | — |
| T2-02 | Location: GPS (coarse), city list, search, time zone | T2 | T1-08 | P0 | Not Started | Works with permission denied | — |
| T2-03 | Prayer-days cache (30 days) + refresh on date/location/tz change | T2 | T2-01, T2-02 | P0 | Not Started | Works offline after first run | — |
| T2-04 | Aladhan cross-check client | T2 | T2-03 | P2 | Not Started | Network failure never breaks UI | — |
| T2-05 | Home screen (Hijri + Gregorian, location, times, next prayer + countdown, Athan status, shortcuts) | T2 | T2-03, T1-07 | P0 | Not Started | Meets FR-E1 in both languages | — |
| T2-06 | Location picker screen | T2 | T2-02 | P1 | Not Started | Search + list + GPS | — |
| T3-01 | Audio importer: **private copy** of the file bytes (temp file + rename), hash, duration, size, per-file errors; original URI never stored | T3 | T1-04 | P0 | Not Started | Multi-select; duplicates rejected; plays after original is moved, renamed and deleted | — |
| T3-02 | Athan sounds repository | T3 | T3-01 | P0 | Not Started | CRUD tests | — |
| T3-03 | Alert-sound library repository (shared, reusable, delete blocked while in use) — M2 | T3 | T3-01 | P0 | Not Started | Tests | — |
| T3-04 | Preview player (`just_audio`) | T3 | T1-08 | P0 | Not Started | One preview at a time | — |
| T3-05 | Athan Sounds screen + folder detail (incl. "file missing" state, size per file and folder) | T3 | T3-02, T3-04, T1-07 | P0 | Not Started | Meets FR-E2, FR-E3, FR-A8 | — |
| T3-06 | Storage usage service (per file, per folder, total) for Athan screens and Settings → Storage | T3 | T3-02 | P0 | Not Started | Totals match files on disk; update after import/delete | — |
| T5-01 | Alerts repository + validation — M2 | T5 | T5-05 | P0 | Not Started | Name, ≥1 day, 0–180 min, sound required | — |
| T5-02 | Alerts list screen — M2 | T5 | T5-01, T1-07 | P0 | Not Started | Meets FR-E4 | — |
| T5-03 | Add/Edit alert screen (sound pick/preview via T3) — M2 | T5 | T5-01, T3-03, T3-04 | P0 | Not Started | Meets FR-E5 | — |
| T5-04 | `EventPlanner` (30 days; Athan events in M1, alert events added in M2; weekday of trigger; alerts independent of Athan toggles; Ramadan; empty folders) | T5 | T1-04 | P0 | Not Started | Unit tests incl. offsets across midnight, DST zone, alert with Athan disabled | — |
| T5-05 | `ScheduleSync` + all sync triggers (app open/resume, settings, location, sounds, alerts) + handling of `PlanResult` rejection + expiry banner (< 7 days) | T5 | T5-04, T1-05 | P0 | Not Started | Every schedule-affecting change calls sync once; rejected sync keeps old schedule shown and retries | — |
| T5-06 | Settings screen (incl. audio settings, Settings → Storage) + onboarding + permissions/background guide (incl. MIUI Autostart steps) | T5 | T1-07, T1-05, T3-06 | P0 | Not Started | Meets FR-E6, FR-A8 | — |
| PM-02 | Review every PR and hand-off report | PM | T1–T5 | P0 | Not Started | Notes in DEVELOPMENT_LOG | — |
| PM-03 | Integration: real engine, remove fakes, end-to-end | PM | T2–T5 | P0 | Not Started | Full flow on emulator | — |
| PM-04 | Device test plan; owner runs it on the Redmi | PM + owner | PM-03 | P0 | Not Started | All NFR-1 scenarios pass | — |
| PM-05 | README build/install guide, signed release AAB + APK, privacy policy, Play listing checklist, final docs | PM | PM-04 | P0 | Not Started | Owner builds and installs from guide; Play pre-launch report has no blocking issues | — |

## 4. What goes first

1. **PM-01c**: owner gives final approval of revision 3.
2. **T1** (single thread): project, dependency audit for API 24, CI, schema, Pigeon contract, theme, router.
3. **T4-11 reliability test on the Redmi**, built by T4 right after T1 (T4-01…T4-06, T4-10). Full feature work starts only once the owner confirms it on the device. T2, T3 and T5 may scaffold on fakes meanwhile.
4. **M1, core Athan:** T2, T3 (except T3-03), the rest of T4 (except T4-09), and T5-04…T5-06.
5. **M2, custom alerts:** T3-03, T5-01…T5-03, alert events in T5-04, and T4-09 conflict queue.
6. **PM-03 / PM-04** integration and device testing, then **PM-05** Play-ready release.
