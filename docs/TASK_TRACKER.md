# Task Tracker

Statuses: **Not Started · In Progress · Under Review · Blocked · Completed**.
A task is *Completed* only when its PR is merged **and** its acceptance criteria are verified (CI green + reviewer check; device-only criteria verified on a real phone). The *Verified* column records how.

## 1. Development threads

| Thread | Name | Owns (packages / files) | Starts after |
|---|---|---|---|
| PM | Project manager (this thread) | `docs/`, reviews, task register, hand-offs | — |
| T1 | Foundation & design system | Gradle, CI, `core/*`, `navigation/`, `SmartAthanApp`, manifest skeleton, `strings.xml` skeleton | Approval |
| T2 | Prayer times & location | `feature/prayertimes/*` (incl. Home screen) | T1 merged |
| T3 | Audio library & playback | `audio/*`, `feature/athan/*` | T1 merged |
| T4 | Scheduling & background engine | `scheduling/*`, `feature/settings/*`, permission/onboarding flow | T1 merged |
| T5 | Custom alerts | `feature/alerts/*` | T1 merged |
| PM (+ owner) | Integration & QA | End-to-end wiring fixes, device test plan, release build | T2–T5 merged |

T2, T3, T4 and T5 run **in parallel** against the interfaces T1 defines. Five development threads keeps each scope small and avoids two threads editing the same package. Integration and QA stay in the PM thread so one place owns the whole picture.

## 2. Roadmap

| Phase | Content | Exit criterion |
|---|---|---|
| 1 Analysis | This proposal, requirements with IDs, open questions | Owner approves proposal and answers Q1–Q6 |
| 2 Architecture | ARCHITECTURE.md decisions approved; T1 codifies interfaces | D-01…D-10 approved, T1 merged |
| 3 UI/UX | Design system and screen layouts (in T1, refined per feature) | Owner reviews screenshots of the shell and themes |
| 4 Implementation | T2–T5 in parallel | All feature PRs merged, CI green |
| 5 Integration | Wire real implementations, remove fakes, resolve conflicts | App runs end to end on emulator |
| 6 Testing | Unit tests in CI; device test plan (background, locked, recents, reboot, Doze, Android 10/13/14/15) | Device test checklist signed off by owner |
| 7 Delivery | README build/run guide, signed release APK/AAB, final docs | Owner acceptance |

## 3. Task register

| ID | Task | Thread | Depends on | Priority | Status | Acceptance criteria | Verified |
|---|---|---|---|---|---|---|---|
| PM-01 | Requirements analysis, architecture proposal, central docs | PM | — | P0 | Under Review | Owner approves the docs PR and answers open questions | — |
| T1-01 | Gradle project, version catalog, Hilt, minSdk 26 / target 36 | T1 | PM-01 | P0 | Not Started | `./gradlew assembleDebug` succeeds in CI | — |
| T1-02 | GitHub Actions CI (build, lint, unit tests) | T1 | T1-01 | P0 | Not Started | CI runs on every PR and blocks on failure | — |
| T1-03 | Core models (`Prayer`, `PrayerTimes`, `AppLocation`, `AlertOffset`, `WeekDays`) | T1 | T1-01 | P0 | Not Started | Matches INTEGRATION_GUIDE §2, unit tests for `WeekDays` mask | — |
| T1-04 | Room database with all tables, DAOs, schema export | T1 | T1-03 | P0 | Not Started | Schema JSON exported; DAO tests pass | — |
| T1-05 | `SettingsRepository` (DataStore) with all keys | T1 | T1-03 | P0 | Not Started | Read/write tests pass | — |
| T1-06 | Domain interfaces + in-memory fakes for parallel threads | T1 | T1-03 | P0 | Not Started | Interfaces in INTEGRATION_GUIDE compile, fakes bound by a debug Hilt module | — |
| T1-07 | Design system (colours, typography, Arabic font, components, light/dark) | T1 | T1-01 | P0 | Not Started | Preview screenshots in PR, owner OK | — |
| T1-08 | Navigation shell, bottom bar, placeholder screens, RTL + language switch | T1 | T1-07 | P0 | Not Started | App launches; Arabic mirrors correctly | — |
| T1-09 | Manifest skeleton (permissions, receivers/service declared as stubs, notification channels) | T1 | T1-01 | P0 | Not Started | Matches ARCHITECTURE §8 | — |
| T2-01 | `PrayerTimesCalculator` with Umm Al-Qura + Ramadan Isha +30 | T2 | T1-06 | P0 | Not Started | Unit tests match Aladhan `method=4` for Makkah, Riyadh, Cairo, London on 6+ dates incl. a Ramadan date, ±1 min | — |
| T2-02 | `LocationRepository`: GPS (coarse), manual city list, Geocoder search, time zone | T2 | T1-06 | P0 | Not Started | Works with permission denied (manual path) | — |
| T2-03 | `PrayerTimesRepository` + `prayer_day` cache (30 days), refresh on date/location/tz change | T2 | T2-01, T2-02 | P0 | Not Started | Offline after first run still yields times | — |
| T2-04 | Aladhan cross-check client and error handling | T2 | T2-03 | P2 | Not Started | Network failure never breaks the UI; diff logged | — |
| T2-05 | Home screen (dates, location, five times, next prayer + countdown, Athan status, shortcuts) | T2 | T2-03, T1-08 | P0 | Not Started | Meets FR-E1, both languages | — |
| T2-06 | Location picker screen | T2 | T2-02 | P1 | Not Started | Search + list + use GPS | — |
| T3-01 | `AudioImporter` + `AudioFileStore` (copy, hash, duration, per-file errors) | T3 | T1-06 | P0 | Not Started | Multi-select import; duplicates rejected; survives source deletion | — |
| T3-02 | `AthanSoundRepository` | T3 | T3-01, T1-04 | P0 | Not Started | CRUD tests | — |
| T3-03 | `RandomSoundPicker` (no immediate repeat, skips missing files) | T3 | T3-02 | P0 | Not Started | Unit tests: 1 file, N files, missing files, empty | — |
| T3-04 | `PreviewPlayer` | T3 | T1-06 | P0 | Not Started | Single preview at a time, stops on leave | — |
| T3-05 | `PlaybackService` (foreground, ExoPlayer, Stop action, focus, fade-in, max duration, queue) | T3 | T1-09 | P0 | Not Started | Plays with screen locked; Stop works from lock screen | — |
| T3-06 | Athan Sounds screen + folder detail | T3 | T3-02, T3-04, T1-08 | P0 | Not Started | Meets FR-E2, FR-E3 | — |
| T4-01 | `EventPlanner` (pure, 48 h window, weekday of trigger moment) | T4 | T1-06 | P0 | Not Started | Unit tests: before/after offsets across midnight, disabled flags, Ramadan, DST zone | — |
| T4-02 | `AlarmScheduler` diff + `scheduled_alarm` table | T4 | T4-01, T1-04 | P0 | Not Started | Re-running schedule twice yields no duplicates (Robolectric) | — |
| T4-03 | Receivers: alarm, boot, package replaced, time/tz change, exact-alarm permission change | T4 | T4-02 | P0 | Not Started | Reboot restores alarms on device | — |
| T4-04 | WorkManager safety-net re-plan | T4 | T4-02 | P1 | Not Started | Periodic job registered once | — |
| T4-05 | Permissions & onboarding flow (notifications, exact alarm, battery optimisation, OEM guidance) | T4 | T1-08 | P0 | Not Started | Each permission state reflected in Settings | — |
| T4-06 | Settings screen | T4 | T4-05, T1-05 | P0 | Not Started | Meets FR-E6 | — |
| T5-01 | `AlertSoundRepository` (shared alert-sound library using T3's importer interface) | T5 | T1-06 | P0 | Not Started | One sound reusable by many alerts; deletion blocked while in use | — |
| T5-02 | `AlertRepository` + validation | T5 | T1-04 | P0 | Not Started | Name non-blank, ≥1 day, minutes 0–180, sound required | — |
| T5-03 | Custom Alerts list screen | T5 | T5-02, T1-08 | P0 | Not Started | Meets FR-E4, FR-D9 | — |
| T5-04 | Add/Edit Alert screen | T5 | T5-01, T5-02 | P0 | Not Started | Meets FR-E5; preview works | — |
| PM-02 | Review each thread's PR and hand-off report | PM | T2–T5 PRs | P0 | Not Started | Review notes recorded in DEVELOPMENT_LOG | — |
| PM-03 | Integration: replace fakes, end-to-end wiring | PM | T2–T5 | P0 | Not Started | Debug app runs full flow on emulator | — |
| PM-04 | Device test plan + owner run | PM + owner | PM-03 | P0 | Not Started | All NFR-1 scenarios pass on owner's phone | — |
| PM-05 | README build/run guide, release build, final docs | PM | PM-04 | P0 | Not Started | Owner can build and install from the guide | — |

## 4. What goes first

1. **PM-01** — owner approves this proposal (now).
2. **T1-01 → T1-09** — everything else depends on the shared models, database, interfaces and navigation shell.
3. **T2, T3, T4, T5 in parallel.** Within them, the highest-risk items first: T4-01/T4-02/T4-03 (scheduling) and T3-05 (playback service), then T2-01 (Umm Al-Qura accuracy).
4. **PM-03/PM-04** integration and device testing.
