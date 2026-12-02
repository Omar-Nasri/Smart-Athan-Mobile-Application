# Integration Guide

How the development threads share one codebase without conflicting. Every thread must read this file and [ARCHITECTURE.md](ARCHITECTURE.md) before starting.

## 1. Ownership and change rules

- Each thread edits **only the paths it owns** (see [TASK_TRACKER.md §1](TASK_TRACKER.md#1-development-threads)).
- Shared files owned by T1: `lib/core/*`, `lib/app.dart`, router, ARB files, `pubspec.yaml`, `android/app/build.gradle(.kts)`, `AndroidManifest.xml`, `pigeons/engine_api.dart`. After T1 merges, other threads may **append** (a string, a route, a dependency, a receiver declaration) but not rename or remove entries. List appends in the hand-off report.
- **The Pigeon contract is frozen after T1.** A change needs a note to PM first, because it touches T4 (Kotlin) and T5 (Dart) at once. PM bumps the contract version and both sides update in one PR.
- drift schema changes after T1 need a migration with a version bump coordinated by PM. The native schedule store is T4's alone.
- Changing a decision in ARCHITECTURE.md needs PM review first.

## 2. Shared interfaces

### 2.1 Dart (defined in T1, implemented by the owning thread)

```dart
enum Prayer { fajr, dhuhr, asr, maghrib, isha }
class AppLocation { double latitude, longitude; String name; String timeZoneId; LocationSource source; }
class PrayerDay { DateTime date; Map<Prayer, DateTime> times; DateTime sunrise; }   // times in UTC
enum OffsetDirection { before, after }
class WeekDays { int mask; bool contains(int weekday); }                             // DateTime.monday..sunday
class SoundRef { int id; String displayName; String filePath; int? durationMs; bool exists; }
class CustomAlert { int id; String name; Prayer prayer; OffsetDirection direction; int minutes; WeekDays days; SoundRef sound; bool enabled; }

// T2
abstract class LocationRepository { Stream<AppLocation?> watch(); Future<AppLocation> refreshFromGps(); Future<void> setManual(AppLocation l); }
abstract class PrayerTimesRepository { Stream<PrayerDay?> watchDay(DateTime date); Future<List<PrayerDay>> range(DateTime from, int days); }
// T3
abstract class AudioImporter { Future<List<ImportResult>> pickAndImport(ImportTarget target); }
abstract class AthanSoundRepository { Stream<List<SoundRef>> watch(Prayer p); Stream<Map<Prayer, int>> watchCounts(); Future<void> delete(int id); }
abstract class AlertSoundRepository { Stream<List<SoundRef>> watchAll(); Future<bool> delete(int id); }
abstract class PreviewPlayer { Stream<PreviewState> get state; Future<void> play(SoundRef s); Future<void> stop(); }
// T5
abstract class AlertRepository { Stream<List<CustomAlert>> watchAll(); Future<int> upsert(CustomAlert a); Future<void> delete(int id); Future<void> setEnabled(int id, bool on); }
abstract class ScheduleSync { Future<void> sync(String reason); }   // the ONLY way to change the schedule
// T1 interface, T4 Android implementation
abstract class BackgroundEngine { Future<PlanResult> replacePlan(SchedulePlan p); Future<EngineStatus> status(); Stream<PlaybackState> playback(); Future<PermissionStatus> permissions(); /* + calls in ARCHITECTURE §8 */ }
```

### 2.2 Dart ↔ Kotlin

The Pigeon contract in [ARCHITECTURE.md §8](ARCHITECTURE.md#8-flutter--kotlin-communication) is the only bridge. Rules:
- Times are UTC epoch milliseconds. File paths are absolute paths in the app sandbox.
- Kotlin never reads the drift database, and Dart never reads the native store. Data crosses only through the contract.
- Notification text is sent localised from Dart.
- `replacePlan` is transactional: Kotlin validates and persists the whole plan before returning `PlanResult.accepted = true`; on any failure it returns `accepted = false` with `errors` and keeps the previous plan. Dart must never assume success without `accepted == true`.
- Kotlin, not Dart, chooses the random Athan file at playback time. Dart sends the full candidate list; it must not pre-pick.
- Audio files referenced in a plan must be inside the app's private audio directory. Kotlin rejects any other path.

**Integration rule:** any Dart code that changes something affecting the schedule (alerts, settings, sounds, location, day change) calls `ScheduleSync.sync(reason)`. Nobody else calls `BackgroundEngine.replacePlan`, and nothing but T4's `AlarmArmer` touches `AlarmManager`.

## 3. Fakes for parallel work

T1 provides fakes for every Dart interface, including a `FakeBackgroundEngine` that records plans. Feature threads run their screens on fakes until the real implementations land. At integration (PM-03) the fakes leave the app and stay in tests.

## 4. Branches and pull requests

- One branch per thread, `claude/<thread-topic>`, PR against `main`.
- Small PRs per task group; CI must be green; the PM thread reviews before the owner merges.
- Do not rebase shared branches; merge `main` into your branch when it moves.
- **Commit authorship (owner rule):** commits carry no Claude co-author or session trailers (`Co-Authored-By: Claude …`, `Claude-Session: …`). Author commits as `Omar Nasri <107843147+Omar-Nasri@users.noreply.github.com>`.

## 5. Hand-off report (required with every PR)

1. Files created or modified.
2. Functionality implemented (task IDs).
3. Public interfaces exposed or consumed.
4. Configuration and manifest changes.
5. Permissions added.
6. Tests: what ran, results (implemented vs tested vs verified on device).
7. Known bugs and limitations.
8. Integration instructions for other threads.
