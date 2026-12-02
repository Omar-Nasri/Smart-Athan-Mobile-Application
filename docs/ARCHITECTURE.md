# Architecture

> Status: **Proposed.** Decisions marked *Proposed* become *Approved* once the owner signs off. After approval, no thread may change them without a review by the project-manager thread (see [INTEGRATION_GUIDE.md](INTEGRATION_GUIDE.md)).

## 1. Technology stack

| Concern | Choice | Why |
|---|---|---|
| Platform | Native Android | Background alarms, foreground services and boot handling are Android-specific. Native gives direct, well-documented control of them. |
| Language | Kotlin 2.x | Official Android language, coroutines and Flow. |
| UI | Jetpack Compose + Material 3 | Modern declarative UI, built-in RTL support, theming, animations. |
| Navigation | Navigation Compose (type-safe routes) | Standard, supports deep links from notifications. |
| DI | Hilt | Standard for Android; works with WorkManager, services and receivers. |
| Database | Room (SQLite) | Relational data (sounds, alerts, scheduled alarms), migrations, Flow queries. |
| Preferences | Jetpack DataStore (Preferences) | Settings; async, safe. |
| Concurrency | Coroutines + Flow | |
| Prayer times | `com.batoulapps.adhan:adhan2` (Adhan Kotlin) with `CalculationMethod.UMM_AL_QURA` | Open-source, widely used, offline, deterministic. |
| Prayer-time cross-check | Aladhan REST API, `method=4` (Umm Al-Qura University, Makkah) via Retrofit + kotlinx.serialization | Real API for verification and the "API" requirement; see D-04. |
| Hijri date | `java.time.chrono.HijrahDate` (Umm Al-Qura calendar, built into Android 8+) | No extra dependency, same calendar authority. |
| Location | Fused Location Provider (Play Services), coarse; bundled city list (JSON) + Android `Geocoder` search | Coarse location is enough for prayer times (±1 min). |
| Scheduling | `AlarmManager.setAlarmClock()` with exact-alarm permission; WorkManager daily safety net | Only exact alarms meet the ±1 minute requirement in Doze. |
| Audio | Media3 ExoPlayer inside a `mediaPlayback` foreground service | Background-safe playback, audio focus, notification controls. |
| Metadata | `MediaMetadataRetriever` | Duration and title of imported files. |
| Fonts | IBM Plex Sans Arabic (Arabic + Latin), bundled | Readable Arabic, matching Latin glyphs. *Proposed; Noto Naskh Arabic is the alternative.* |
| Build | Gradle (Kotlin DSL) + version catalog, AGP 8.x | |
| SDK levels | `minSdk 26`, `targetSdk`/`compileSdk 36` | Android 8.0+ covers >95% of active devices. |
| Tests | JUnit, Turbine, Robolectric for receivers, Compose UI tests | |
| CI | GitHub Actions: build, lint, unit tests on every PR | Gives every thread a shared, objective "it builds" check. |

## 2. Application architecture

Single Gradle module `:app`, organised **by feature**, each feature split into `data / domain / ui`. A multi-module build is not needed at this size and would slow down every thread.

```
UI (Compose screens + ViewModels, StateFlow)
        │ calls
Domain  (use cases, pure Kotlin models, interfaces)
        │ implemented by
Data    (Room DAOs, DataStore, file storage, Aladhan client, location)
        │
Platform (AlarmManager, BroadcastReceivers, PlaybackService, WorkManager)
```

Rules: UI never touches Room, AlarmManager or files directly. Domain has no Android imports except `java.time`. Platform code talks to the domain through the interfaces listed in [INTEGRATION_GUIDE.md](INTEGRATION_GUIDE.md).

### Package layout

```
com.smartathan
├── SmartAthanApp.kt                 (Hilt application, notification channels)
├── core/
│   ├── model/        Prayer, PrayerTimes, Location, AlertOffset, WeekDays …
│   ├── database/     AppDatabase, migrations, converters
│   ├── datastore/    SettingsRepository
│   ├── designsystem/ theme, colours, typography, shared components
│   ├── i18n/         locale handling, digit formatting
│   └── util/         time, files, permissions helpers
├── feature/
│   ├── prayertimes/  data (calculator, Aladhan, location, cache) · domain · ui (Home)
│   ├── athan/        data (AthanSoundRepository) · domain (RandomSoundPicker) · ui (folders, folder detail)
│   ├── alerts/       data (AlertRepository, AlertSoundRepository) · domain · ui (list, edit)
│   └── settings/     ui (Settings screen, permission/battery helpers)
├── audio/            AudioImporter, AudioFileStore, PreviewPlayer, PlaybackService
├── scheduling/       EventPlanner, AlarmScheduler, receivers, RescheduleWorker
└── navigation/       NavHost, routes, bottom bar
```

## 3. Navigation

Bottom navigation with 4 tabs: **Home · Athan · Alerts · Settings**.
Pushed screens: *Folder detail* (from Athan), *Add/Edit alert* (from Alerts), *Location picker* (from Home and Settings), *Permissions guide* (from Settings and the first-run flow).
First run: short onboarding (language → location → notifications → exact alarms → battery optimisation).
Deep links: tapping an Athan/alert notification opens Home with a "Stop" action visible.

## 4. Data model

### Room tables

**athan_sound**

| Column | Type | Notes |
|---|---|---|
| id | Long PK | |
| prayer | Text enum | FAJR, DHUHR, ASR, MAGHRIB, ISHA |
| display_name | Text | Original file name without extension |
| file_path | Text | Relative path inside app storage, e.g. `audio/athan/fajr/<uuid>.mp3` |
| duration_ms | Long? | From metadata, null if unknown |
| size_bytes | Long | |
| content_hash | Text | SHA-256, prevents duplicate imports into the same folder |
| imported_at | Instant | |

**alert_sound** (shared library of alert sounds, independent of Athan folders)

| Column | Type | Notes |
|---|---|---|
| id | Long PK | |
| display_name, file_path, duration_ms, size_bytes, content_hash, imported_at | | As above; path under `audio/alerts/` |

**custom_alert**

| Column | Type | Notes |
|---|---|---|
| id | Long PK | |
| name | Text | Required |
| prayer | Text enum | |
| direction | Text enum | BEFORE, AFTER |
| offset_minutes | Int | 0–180 |
| days_mask | Int | Bit per `DayOfWeek` (Mon=bit0 … Sun=bit6) |
| sound_id | Long FK → alert_sound (RESTRICT) | Reuse: many alerts may point to one sound |
| enabled | Boolean | |
| created_at, updated_at | Instant | |

**prayer_day** (cache of computed/fetched times)

| Column | Type | Notes |
|---|---|---|
| date | LocalDate | PK part |
| location_key | Text | PK part, rounded lat/lng + method |
| fajr, sunrise, dhuhr, asr, maghrib, isha | Instant | |
| source | Text | LOCAL or ALADHAN |
| computed_at | Instant | |

**scheduled_alarm** (what is currently registered with AlarmManager)

| Column | Type | Notes |
|---|---|---|
| event_key | Text PK | e.g. `ATHAN:2026-12-03:FAJR`, `ALERT:42:2026-12-03` |
| request_code | Int unique | Stable PendingIntent request code |
| trigger_at | Instant | |
| kind | Text | ATHAN, ALERT, EMPTY_FOLDER_NOTICE, REPLAN |

### DataStore settings

`athanEnabled` (global), `athanEnabledPerPrayer` (5 flags), `location` (mode GPS/MANUAL, lat, lng, display name, time zone id), `calculationMethod` (fixed `UMM_AL_QURA`, shown read-only), `ramadanIshaAdjustment` (default on), `audioStream` (ALARM default / MEDIA), `volume` (0–100 %), `fadeInSeconds`, `maxPlaybackSeconds` (0 = full), `vibrate`, `lastPickedSoundPerPrayer`, `language` (system / ar / en), `theme`, `onboardingDone`.

### File storage

Imported audio is **copied** into `filesDir/audio/…` (private app storage). The database stores the relative path. This removes any dependence on the original file's location or on URI permissions (decision D-06).

## 5. Prayer-time pipeline

1. `LocationRepository` returns the active location (GPS fix cached, or manual city).
2. `PrayerTimesCalculator` (Adhan, `UMM_AL_QURA`, standard Asr) computes times for a date in the location's time zone.
3. In Ramadan (Hijri month 9 via `HijrahDate`), Isha gets **+30 min** (90 → 120 min after Maghrib), as the Umm Al-Qura method specifies and as the Adhan library documents.
4. Results are stored in `prayer_day` for today + next 30 days.
5. `AladhanVerifier` (optional, when online) fetches the monthly calendar with `method=4` and logs differences > 2 min. A unit test pins known Makkah dates against Aladhan output.
6. `PrayerTimesRepository.observeToday()` exposes a `Flow` used by Home and by the scheduler.

## 6. Scheduling engine

**Planner (pure Kotlin, unit-tested):** given settings, cached prayer days, alerts and "now", it returns the list of events in the window *now → now + 48 h*: Athan events (if global and per-prayer flags allow), alert events (prayer time ± offset, filtered by the weekday of the trigger moment), and one REPLAN event shortly after midnight.

**Scheduler (platform):** diffs planned events against `scheduled_alarm`:
- cancels alarms no longer planned,
- registers new ones with `AlarmManager.setAlarmClock()` and a PendingIntent whose request code comes from `scheduled_alarm`, using `FLAG_UPDATE_CURRENT | FLAG_IMMUTABLE`,
- leaves unchanged ones alone.

This diff makes rescheduling idempotent, so duplicates cannot accumulate (NFR-2).

**Re-plan triggers:** app start · alarm fired · REPLAN alarm · `BOOT_COMPLETED` · `MY_PACKAGE_REPLACED` · `TIME_SET` · `TIMEZONE_CHANGED` · `SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED` · location change · settings change · alert add/edit/delete/toggle · sound added to an empty folder · WorkManager periodic job every 12 h (safety net).

**When an alarm fires:** `AlarmReceiver` starts `PlaybackService` as a foreground service (allowed from an exact alarm) with the event key. For Athan, `RandomSoundPicker` chooses a file from the folder (excluding the last pick when there are 2+ files, skipping missing files). Empty folder → notification "No Athan sound assigned for Asr" instead of playback. Then the scheduler re-plans.

**Permission fallback:** if exact alarms are denied, the app schedules with `setAndAllowWhileIdle()` (may fire minutes late), shows a persistent warning on Home and Settings, and offers a one-tap link to the system setting.

## 7. Audio

- **Import:** `ActivityResultContracts.OpenMultipleDocuments` with `audio/mpeg` (plus `audio/*` fallback for files misreported by some file managers; content is checked by `MediaMetadataRetriever`). Copy, hash, read duration, insert row. Failures are reported per file.
- **Preview:** `PreviewPlayer` (ExoPlayer, in-app, stops when leaving the screen; only one preview at a time).
- **Scheduled playback:** `PlaybackService` (`foregroundServiceType="mediaPlayback"`), ExoPlayer, audio attributes `USAGE_ALARM` by default so it plays even if media volume is 0, audio focus handling, ongoing notification with **Stop**, optional fade-in and max duration, wake lock for the playback duration only. If an Athan and an alert overlap, they are queued (Athan first).
- **Missing files:** detected before playback; the row is flagged in the UI ("file missing") and a fallback is chosen.

## 8. Android permissions

| Permission | API | Purpose | How obtained |
|---|---|---|---|
| `SCHEDULE_EXACT_ALARM` | 31+ | Exact Athan/alert timing | User grants in system settings; app links there and listens for changes |
| `POST_NOTIFICATIONS` | 33+ | Playback notification, empty-folder notice | Runtime prompt |
| `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK` | 28+/34+ | Playback service | Normal, manifest |
| `RECEIVE_BOOT_COMPLETED` | all | Restore alarms after reboot | Normal, manifest |
| `WAKE_LOCK` | all | Keep CPU on while playing | Normal, manifest |
| `ACCESS_COARSE_LOCATION` | all | Prayer-time location | Runtime prompt, optional (manual city otherwise) |
| `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` | 23+ | Ask to exempt from battery optimisation | System dialog; optional, explained in onboarding |
| `INTERNET`, `ACCESS_NETWORK_STATE` | all | Aladhan cross-check, city search | Normal |

No storage permission is needed: the system file picker grants access to the chosen files.
`USE_EXACT_ALARM` is **not** used by default because Google Play restricts it to apps whose core function is an alarm clock or calendar (see KNOWN_ISSUES R-02).

## 9. Localisation and design

- `values/strings.xml` (en) and `values-ar/strings.xml`; per-app language via `AppCompatDelegate.setApplicationLocales` (Android 13 system picker supported).
- Compose layouts use start/end, never left/right, so RTL mirrors automatically. Directional icons use `AutoMirrored` variants.
- Prayer names in Arabic use their proper names (الفجر، الظهر، العصر، المغرب، العشاء).
- Design system: deep green / teal primary, warm gold accent, neutral surfaces, light and dark themes, subtle geometric pattern used only on the Home header. Defined once in `core/designsystem` and used by every screen.

## 10. Decision record

| ID | Decision | Status |
|---|---|---|
| D-01 | Native Android, Kotlin, Jetpack Compose, Material 3 | Proposed |
| D-02 | Single `:app` module, feature packages, clean layers | Proposed |
| D-03 | Room + DataStore for persistence | Proposed |
| D-04 | Umm Al-Qura times computed on device (Adhan library); Aladhan `method=4` used as online cross-check | Proposed, needs owner confirmation (Q2) |
| D-05 | Exact alarms via `setAlarmClock()`, idempotent diff scheduler, 48 h window, WorkManager safety net | Proposed |
| D-06 | Imported audio (Athan and alert sounds) copied into app storage rather than referenced by URI | Proposed, needs owner confirmation (Q5) |
| D-07 | Playback in a `mediaPlayback` foreground service with ExoPlayer, `USAGE_ALARM` stream default | Proposed |
| D-08 | `SCHEDULE_EXACT_ALARM` (user-granted), not `USE_EXACT_ALARM` | Proposed |
| D-09 | minSdk 26, targetSdk 36 | Proposed |
| D-10 | GitHub Actions CI: build + lint + unit tests required before merge | Proposed |
