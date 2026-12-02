# Architecture

> Status: **Revision 3, ready for final approval.** Revision 1 (native Kotlin + Compose) was replaced at the owner's request on 2026-12-02 by **Flutter (Dart) + native Kotlin** (revision 2). Revision 3 adds the owner's approval conditions: transactional schedule updates, mandatory private audio copies, storage usage, the Athan/alert conflict rule, and the device reliability test. Decisions marked *Approved* were confirmed by the owner; *Proposed* ones are approved together with this revision. After approval, no thread may change them without a review by the project-manager thread (see [INTEGRATION_GUIDE.md](INTEGRATION_GUIDE.md)).

## 0. Summary

- **Flutter (Dart)** owns everything the user sees and all app logic: screens, navigation, Athan folder management, custom alerts, settings, prayer-time calculation, the database, and **planning** which events should fire when.
- **Kotlin (native Android)** owns everything that must work when Flutter is not running: exact alarms, receivers, reboot recovery, the foreground playback service, random file choice at fire time, notifications, permissions and OEM settings.
- They talk through **Pigeon**-generated, type-safe platform channels. Dart sends native a complete **schedule plan** for the next 30 days. From then on, native fires alarms, plays audio, and restores after reboot **without starting the Flutter engine**.
- No third-party Flutter plugin sits on the critical path (alarm → playback). Plugins are used only for UI-time features (file picker, preview player, location, storage paths).

## 1. Comparison with revision 1 (native Kotlin)

| Criterion | Rev 1: Native Kotlin + Compose | Rev 2: Flutter + Kotlin |
|---|---|---|
| Background reliability (alarms, boot, playback) | Native | **Same**: the alarm → playback path is pure Kotlin in both |
| Future iOS | Full rewrite of UI and logic | UI, logic, database and planner reused; only the native engine is written again for iOS |
| UI development speed, hot reload | Good | Better |
| Languages and toolchains | 1 (Kotlin, Gradle) | 2 (Dart + Kotlin, Flutter + Gradle) |
| Logic shared between UI and background | Direct calls | Across a channel; the plan must be computed in Dart and handed to native |
| Behaviour when the app has not been opened for a long time | Native re-plans itself every day | Native runs on the last plan (30 days); after that it needs the app opened, or a background Dart refresh (see §6.5) |
| APK size | ~8–12 MB | ~18–25 MB (Flutter engine) |
| Minimum Android | 26 proposed | 24 requested; feasible (see §9) |
| Testing | JUnit/Robolectric/Compose | Dart unit + widget tests, Kotlin JUnit/Robolectric, emulator smoke tests |
| Overall risk | Lower | Slightly higher (two codebases, contract to keep in sync), and acceptable with the safeguards below |

**Verdict:** Flutter + Kotlin is a sound choice for these goals, **provided** the rules in §2 hold. The extra cost is a second language and a channel contract. Reliability is not reduced, because the part that must be reliable stays native.

## 2. Non-negotiable rules for this architecture

1. The fire path (AlarmManager → receiver → foreground service → audio) is **Kotlin only**. It never depends on the Flutter engine being alive when an alarm fires.
2. Native persists its own copy of the schedule, so reboot recovery works **entirely from Kotlin's persisted data**.
3. Schedule updates are **transactional**: Kotlin validates and persists the complete new schedule before acknowledging success, and keeps the previous valid schedule if anything fails (§6.2).
4. Dart is the single source of truth for *what* should happen (prayer times, alerts, settings). Native is the single source of truth for *what is armed* in AlarmManager.
5. Every Dart change that affects the schedule ends with one call: `ScheduleSync.sync(reason)`. Nothing else talks to the scheduler.
6. Only the platform-neutral Dart interface `BackgroundEngine` is used by app code. The Android implementation sits behind it, so iOS can add its own later.

## 3. Technology stack

### Flutter side

| Concern | Choice | Notes |
|---|---|---|
| SDK | Flutter stable (pinned in `.fvmrc` / CI), Dart 3 | T1 pins the exact version |
| State management | Riverpod (`flutter_riverpod`) | Testable, no global singletons |
| Navigation | `go_router` | Typed routes, deep links from notifications |
| Database | `drift` (SQLite) | Type-safe queries, migrations, streams |
| Settings | Stored in drift (`settings` table) | One storage system, transactional with data |
| Prayer times | `adhan` (Dart port of the Adhan library), `CalculationMethod.umm_al_qura` | Offline, same algorithm family as rev 1 |
| Cross-check | Aladhan REST API, `method=4`, via `dio` | Verification and tests only |
| Hijri date | `hijri` package (Umm Al-Qura tables) | Pure Dart, no `java.time` dependency |
| Time zones | `timezone` + `flutter_timezone` | Needed when the manual city is in another zone |
| Location | `geolocator` (coarse) + bundled city list + `geocoding` search | UI-time only |
| File picking | `file_picker` (system picker) | UI-time only; files are copied, see §7 |
| Preview playback | `just_audio` | UI-time only, not used for scheduled playback |
| Localisation | `flutter_localizations` + `intl`, ARB files (en, ar) | RTL automatic with `Directionality` |
| Fonts | IBM Plex Sans Arabic, bundled | |
| Native bridge | `pigeon` (code generation) | Type-safe Dart ↔ Kotlin API |

Each plugin must support `minSdk 24`; T1 verifies and records the versions (task T1-02).

### Android native side (`android/app/src/main/kotlin/…/engine/`)

| Concern | Choice | Notes |
|---|---|---|
| Language | Kotlin 2.x | |
| Alarms | `AlarmManager.setAlarmClock()` (API 21+), exact-alarm permission on API 31+ | Highest-priority alarm, survives Doze |
| Playback | Media3 ExoPlayer in a foreground `Service` | `foregroundServiceType="mediaPlayback"` on API 29+ |
| Schedule store | Small SQLite DB (`SQLiteOpenHelper`, no Room) in **device-protected storage** | Readable right after reboot; minimal dependency |
| Notifications | `NotificationCompat`, channels on API 26+ | |
| Periodic safety net | WorkManager (API 14+) | Re-arms alarms every 12 h; optional Dart refresh (§6.5) |
| Time | Epoch milliseconds only | Avoids `java.time` (API 26) on API 24–25 |

## 4. Project structure

```
smart_athan/
├── lib/
│   ├── main.dart, app.dart
│   ├── core/          theme/, l10n/, router/, database/ (drift), models/, utils/
│   ├── features/
│   │   ├── prayer_times/   data (calculator, location, cache) · domain · ui (home, location picker)
│   │   ├── athan_sounds/   data (repository, importer) · ui (folders, folder detail)
│   │   ├── alerts/         data · domain · ui (list, edit)
│   │   └── settings/       ui (settings, onboarding, permissions)
│   ├── scheduling/    event_planner.dart (pure), schedule_sync.dart
│   └── platform/      background_engine.dart (interface), android_background_engine.dart, pigeon/ (generated)
├── pigeons/engine_api.dart                (Pigeon contract source)
├── android/app/src/main/kotlin/com/smartathan/
│   ├── MainActivity.kt
│   └── engine/   EngineApiImpl.kt, ScheduleStore.kt, AlarmArmer.kt, AlarmReceiver.kt,
│                 BootReceiver.kt, SystemChangeReceiver.kt, PlaybackService.kt,
│                 SoundPicker.kt, Notifier.kt, Permissions.kt, OemSettings.kt, SafetyNetWorker.kt
├── test/ (Dart unit + widget)   android/app/src/test/ (Kotlin unit/Robolectric)
└── integration_test/            (emulator smoke tests)
```

## 5. Data model

### Flutter database (drift)

| Table | Columns |
|---|---|
| `athan_sounds` | id, prayer (fajr…isha), display_name, file_path (absolute, inside app storage), duration_ms?, size_bytes, content_hash, imported_at |
| `alert_sounds` | id, display_name, file_path, duration_ms?, size_bytes, content_hash, imported_at (shared library, reusable by many alerts) |
| `custom_alerts` | id, name, prayer, direction (before/after), offset_minutes (0–180), days_mask (bit per weekday), sound_id → alert_sounds, enabled, created_at, updated_at |
| `prayer_days` | date, location_key, fajr, sunrise, dhuhr, asr, maghrib, isha (UTC epoch ms), source (local/aladhan), computed_at |
| `settings` | key, value (JSON): athan_enabled, athan_enabled_per_prayer, location, method (umm_al_qura, read-only), ramadan_isha_adjust, audio_stream, volume, fade_in_s, max_play_s, vibrate, language, theme, onboarding_done |

### Native schedule store (Kotlin, device-protected SQLite)

| Table | Columns |
|---|---|
| `planned_event` | event_key (PK, e.g. `ATHAN:2026-12-03:FAJR`), kind (ATHAN / ALERT / EMPTY_FOLDER_NOTICE), trigger_at_ms, title, body, candidate_paths (JSON list), prayer, plan_version |
| `armed_alarm` | event_key (PK), request_code (unique int), trigger_at_ms |
| `engine_state` | plan_version, plan_generated_at, plan_valid_until, last_pick_per_prayer, exact_alarm_degraded, audio settings snapshot |
| `fire_log` | event_key, fired_at_ms, outcome (played / stopped_by_user / empty / file_missing / skipped_late / interrupted / failed), sound_path (read by Dart for the "history" and diagnostics view) |

## 6. Scheduling design

### 6.1 Planning (Dart)

`EventPlanner` is pure Dart and unit-tested. Given settings, prayer days, alerts and "now", it returns every event for the next **30 days**:
- **Athan:** one per enabled prayer per day. `candidate_paths` = all files in that prayer's folder. An empty folder yields an `EMPTY_FOLDER_NOTICE` instead.
- **Alerts:** prayer time ± offset, kept only when the weekday **of the trigger moment** is selected.
- Ramadan: Isha + 30 min (90 → 120 min after Maghrib), Hijri month from the `hijri` package.

### 6.2 Sync (Dart → Kotlin)

`ScheduleSync.sync(reason)` sends the whole plan in one call: `EngineApi.replacePlan(plan)`. Kotlin handles it as one all-or-nothing transaction:

1. **Validate** the whole plan before touching storage: `version` greater than the stored version, `validUntilMs` in the future, every event key unique and well-formed, every `kind` and `prayer` known, every trigger time inside `[now − 1 min, validUntil]`, Athan events have ≥ 1 candidate path, every candidate path is inside the app's private audio directory, alert events have exactly 1 path.
2. **Persist** in a single SQLite transaction: delete old `planned_event` rows, insert the new ones, update `engine_state` (version, generated_at, valid_until, audio settings). If any statement fails, the transaction rolls back and the **previous valid plan stays untouched**.
3. **Commit, then arm.** Only after the commit does `AlarmArmer` re-arm from the store. Arming failures are reported but never lose the stored plan; the next re-arm (boot, alarm, safety net) retries.
4. **Acknowledge:** return `PlanResult { accepted, storedVersion, eventCount, armedCount, nextTriggerAtMs, errors }`. Dart treats the sync as successful only when `accepted == true`. On rejection Dart logs the errors, keeps showing the previous schedule as active, retries on the next trigger, and shows a banner if two consecutive syncs fail.

The call is idempotent: sending the same plan version again is accepted as a no-op.

**Refresh triggers (primary mechanism):** every app open and resume · date change while open · location or time zone change · any settings change that affects playback or timing · alert add/edit/delete/toggle · sound added or deleted · permission change. The 12-hour background refresh (§6.5) is an additional safety mechanism only.

**Expiry warning:** the plan covers 30 days. When fewer than **7 days** remain, Home and Settings show a warning banner. When fewer than **3 days** remain, Kotlin also posts a daily notification ("Open Smart Athan to keep prayer times up to date"), because Kotlin can do this without Flutter.

### 6.3 Arming (Kotlin)

`AlarmArmer` keeps only the **next 20 events** registered in AlarmManager (far under Android's 500-alarm limit) and diffs them against `armed_alarm`: it cancels stale ones, adds missing ones and reuses stable request codes. Duplicates cannot accumulate.

### 6.4 Firing (Kotlin only)

`AlarmReceiver` → `ContextCompat.startForegroundService(PlaybackService)` (starting from an exact alarm is an allowed exception to background-start limits) → `SoundPicker` picks at random from `candidate_paths` that still exist, excluding last pick when 2+ remain → ExoPlayer plays with Stop notification → writes `fire_log` → `AlarmArmer` arms the next event.
Empty or all-missing → notification "No Athan sound assigned for Asr".

### 6.5 Restore and keep-alive (Kotlin)

- `BootReceiver` (`BOOT_COMPLETED`, `LOCKED_BOOT_COMPLETED`, `MY_PACKAGE_REPLACED`) and `SystemChangeReceiver` (`TIME_SET`, `TIMEZONE_CHANGED`, `SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED`) re-arm from the store. They never play audio and never start Flutter.
- **Exact-alarm permission denied or revoked (API 31+):** Android cancels the app's exact alarms. `AlarmArmer` switches to `setAndAllowWhileIdle()` (inexact, may be minutes late), records the degraded state in `engine_state`, and posts a notification plus an in-app banner with a button to the system setting. **Restored:** the permission-changed broadcast triggers an immediate re-arm with `setAlarmClock()`, and the warning clears. Android 11 (the Redmi) has no such permission, so this path is tested on API 31+ emulators.
- **Time zone change:** native re-arms at once with absolute times. A notification asks the user to open the app so Dart recomputes for the new location.
- `SafetyNetWorker` (every 12 h) re-arms. **Plan refresh without opening the app:** the worker starts a *headless* Flutter engine running a dedicated Dart entry point (`@pragma('vm:entry-point') backgroundRefresh`) that recomputes and calls `replacePlan`. This is an **enhancement, not on the critical path**. If it fails, the existing 30-day plan still fires. Expiry warnings follow §6.2.

### 6.6 Athan and alert conflicts (Kotlin, `PlaybackService` queue)

Athan always has priority over custom alerts. Rules:

| Situation | Behaviour |
|---|---|
| Alert fires while an Athan is playing | The alert is **not** started and does **not** interrupt the Athan. It is **queued** and plays right after the Athan ends or is stopped. |
| Queued alert becomes too late | If the alert cannot start within **10 minutes** of its scheduled time, it is **skipped**. Kotlin logs it in `fire_log` as `skipped_late` and posts a silent notification: "Alert *Read Quran* was skipped because the Athan was playing". |
| Athan fires while an alert is playing | The alert fades out within 1 second and stops; the Athan starts. The interrupted alert is not resumed and is logged as `interrupted`. |
| Two alerts at the same time | Played one after the other in trigger order, each under the same 10-minute rule. |
| Two Athans overlapping (only possible after a time change) | The later one replaces the earlier one. |
| Empty-folder notice | A notification only, never queued, never blocks anything. |

The 10-minute window is a constant (`ALERT_LATE_WINDOW_MS`) so it can become a setting later. It is long enough to cover a normal Athan (3–6 min) and short enough that a "15 min before Fajr" alert never plays after Fajr.

## 7. Audio

- **Import (Dart), mandatory private copy:** system picker (multi-select, `audio/mpeg` + `audio/*`). The app copies the **actual file bytes** into private internal storage, `getApplicationSupportDirectory()/audio/athan/<prayer>/<uuid>.mp3` or `/audio/alerts/<uuid>.mp3`, then hashes, reads duration and size, and inserts the row. The original URI is **never stored**. After import, moving, renaming or deleting the original on the phone has no effect. The copy is written to a temp file first and renamed only when complete, so a failed import leaves nothing half-written. Absolute paths are valid for Kotlin too (same app sandbox).
- **Delete:** removes the database row and the private copy, then triggers a schedule sync so Kotlin's candidate lists no longer contain the file.
- **Storage usage:** each file shows its size; each folder card shows file count and total size; Settings → Storage shows the total for Athan folders, alert sounds, and everything together.
- **Preview (Dart):** `just_audio`, one at a time, stops on leaving the screen.
- **Random selection at playback time (Kotlin):** `SoundPicker` runs when the alarm fires, not when the plan is made. It filters `candidate_paths` to files that still exist, excludes the file played last time for that prayer when 2 or more remain, and picks uniformly at random. The last pick per prayer is stored in `engine_state`.
- **Scheduled playback (Kotlin):** ExoPlayer, `USAGE_ALARM` by default, audio focus, optional fade-in, wake lock for the duration only. **Plays the full recording by default** until it ends or the user presses Stop (notification, lock screen, or in-app). Configurable audio settings: output stream (alarm/media), volume, fade-in, vibration, and an optional maximum length (off by default). Conflicts between events follow §6.6.

## 8. Flutter ↔ Kotlin communication

**Mechanism:** Pigeon generates Dart and Kotlin code from `pigeons/engine_api.dart`, which wraps a `BasicMessageChannel` with type checks on both sides. Channel name prefix: `smart_athan.engine`.

```dart
// Dart → Kotlin
@HostApi()
abstract class EngineApi {
  PlanResult replacePlan(SchedulePlan plan);      // validate → persist in one transaction → arm; old plan kept on failure
  EngineStatus getStatus();                        // armed count, next event, plan_valid_until, last fire
  PermissionStatus getPermissionStatus();          // notifications, exactAlarm, batteryOptimization, oem hints
  void openExactAlarmSettings();                   // API 31+
  void requestNotificationPermission();            // API 33+
  void requestIgnoreBatteryOptimizations();
  void openOemAutostartSettings();                 // MIUI, EMUI, ColorOS… best effort
  void stopPlayback();
  void testFire(String kind, String prayer);       // diagnostics: plays now via the real path
  List<FireLogEntry> readFireLog(int sinceMs);
}

// Kotlin → Dart (only while the app is running)
@FlutterApi()
abstract class EngineEvents {
  void onPlaybackStateChanged(PlaybackState state);
  void onPermissionChanged(PermissionStatus status);
  void onEventFired(FireLogEntry entry);
}

class PlanResult { bool accepted; int storedVersion; int eventCount; int armedCount; int? nextTriggerAtMs; List<String> errors; }
class SchedulePlan { int version; int generatedAtMs; int validUntilMs; AudioSettings audio; List<PlannedEvent> events; }
class PlannedEvent { String key; String kind; int triggerAtMs; String prayer; String title; String body; List<String> candidatePaths; }
```

All times cross the channel as **UTC epoch milliseconds**. Text shown in notifications (titles in Arabic or English) is localised in Dart and sent ready to display, so Kotlin needs no translation files.

## 9. Minimum Android version: API 24 (Android 7.0)

**Feasible: yes.**

| Item | API 24 status |
|---|---|
| Flutter engine | Flutter's minimum is at or below 24; the team is moving the floor to 24, which matches our choice. T1 confirms for the pinned version. |
| `setAlarmClock()` | Available since API 21 |
| Foreground service | `ContextCompat.startForegroundService` handles API 24–25 (plain `startService`) and 26+ |
| Notification channels | API 26+; `NotificationCompat` ignores them below |
| Media3 ExoPlayer | minSdk 21 |
| WorkManager | minSdk 21 |
| `java.time` | Not available below 26 → native code uses epoch ms; Dart has its own date library |
| Direct Boot (`LOCKED_BOOT_COMPLETED`, device-protected storage) | API 24+ |
| Plugins (`geolocator`, `file_picker`, `just_audio`, `drift`/`sqlite3_flutter_libs`, `path_provider`, `flutter_timezone`) | Expected ≥ 21; T1-02 verifies each and records any exception |

**Not supported:** Android 6.0 and older (API ≤ 23). Documented in the README and enforced by `minSdk 24`.

**Testing per version:** Android 11 on the owner's Redmi Note 8 Pro (real device, MIUI). Emulators in CI: API 24 (minimum), 30, 33, 34, 35/36. These cover the permission paths the Android 11 phone cannot exercise (exact-alarm permission is API 31+, notification permission is API 33+, foreground-service types are API 34+).

## 10. iOS path (future, not in 1.0)

All of `lib/` except `platform/android_background_engine.dart` is reusable. An iOS `BackgroundEngine` would use local notifications with sounds. iOS limits: at most 64 pending notifications and 30-second notification sounds, and no arbitrary background playback. A full-length Athan therefore needs a different approach on iOS. This is documented as a known limitation, not solved in 1.0.

## 11. Localisation and design

ARB files `app_en.arb`, `app_ar.arb`; per-app language setting; `Directionality` mirrors layouts in Arabic; `EdgeInsetsDirectional` everywhere; Arabic prayer names (الفجر، الظهر، العصر، المغرب، العشاء). Material 3 theme with deep green / teal primary and warm gold accent, light and dark, subtle geometric pattern only on the Home header. Defined once in `core/theme`.

## 12. Decision record

| ID | Decision | Status |
|---|---|---|
| D-01 | ~~Native Kotlin + Compose~~ → **Flutter (Dart) for UI and app-facing logic + Kotlin for the entire critical scheduling and playback engine** | **Approved** 2026-12-02 |
| D-02 | Feature-first Flutter structure; Kotlin engine in one `engine` package | Proposed |
| D-03 | drift (SQLite) on Dart side; tiny device-protected SQLite store on native side | Proposed |
| D-04 | Umm Al-Qura computed locally (`adhan` Dart); Aladhan `method=4` for verification only, never an automatic replacement | **Approved** (Q2) |
| D-05 | Dart plans 30 days → Pigeon `replacePlan` (validated, transactional, previous plan kept on failure) → Kotlin arms next 20 with `setAlarmClock()`, diff-based, no duplicates | Proposed (transactional rule **Approved**) |
| D-06 | Imported audio **copied** into private app storage; original URI never stored; storage usage shown | **Approved, mandatory** (Q5) |
| D-07 | Scheduled playback in a Kotlin foreground service with ExoPlayer; preview in Dart with `just_audio` | Proposed |
| D-08 | `SCHEDULE_EXACT_ALARM` (user-granted on 31+), not `USE_EXACT_ALARM` | Proposed |
| D-09 | `minSdk 24`, `targetSdk`/`compileSdk 36` | **Approved**, subject to T1-02 dependency audit |
| D-10 | CI: `flutter analyze`, Dart tests, Kotlin unit tests, debug APK build, emulator smoke tests on API 24 and 30 | Proposed |
| D-11 | Pigeon for all Dart ↔ Kotlin calls; times as UTC epoch ms; notification text localised in Dart | **Approved** (Pigeon) |
| D-12 | No third-party plugin on the alarm → playback path | **Approved** (owner requirement) |
| D-13 | Refresh on app open and every relevant change is primary; headless Dart refresh every 12 h is an extra safety net; expiry warnings at 7 and 3 days | **Approved** |
| D-14 | Athan has priority; alerts queued during an Athan and skipped if > 10 min late; Athan interrupts an alert (§6.6) | Proposed |
| D-15 | Random file chosen by Kotlin at playback time, no consecutive repeat when 2+ files | **Approved** |
| D-16 | Full-length playback with manual stop; audio settings configurable | **Approved** (Q7) |
| D-17 | Custom alerts independent of Athan enable/disable settings | **Approved** (Q6) |
| D-18 | Google Play publication is the 1.0 goal: Play-compliant permissions, privacy policy, signed AAB | **Approved** (Q8) |

## 13. Android permissions

| Permission | API | Purpose |
|---|---|---|
| `SCHEDULE_EXACT_ALARM` | 31+ | Exact timing (user grants in settings) |
| `POST_NOTIFICATIONS` | 33+ | Playback and notice notifications |
| `FOREGROUND_SERVICE` / `FOREGROUND_SERVICE_MEDIA_PLAYBACK` | 28+ / 34+ | Playback service |
| `RECEIVE_BOOT_COMPLETED` | all | Restore after reboot |
| `WAKE_LOCK` | all | Keep CPU on while playing |
| `ACCESS_COARSE_LOCATION` | all | Optional GPS location |
| `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` | 23+ | Ask for exemption |
| `INTERNET`, `ACCESS_NETWORK_STATE` | all | Cross-check, city search |

On **MIUI (owner's Redmi)** two extra manual settings are needed, guided from Settings → Background: **Autostart = on** (otherwise MIUI blocks the boot receiver) and **Battery saver = No restrictions**.
