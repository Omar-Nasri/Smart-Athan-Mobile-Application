# Integration Guide

How the development threads share one codebase without conflicting. Every thread must read this file and [ARCHITECTURE.md](ARCHITECTURE.md) before starting.

## 1. Ownership and change rules

- Each thread edits **only the packages it owns** (see [TASK_TRACKER.md §1](TASK_TRACKER.md#1-development-threads)).
- Shared files owned by T1: `core/*`, `navigation/*`, `AndroidManifest.xml`, `libs.versions.toml`, `strings.xml`. After T1 merges, other threads may **append** to them (new strings, a new route, a receiver declaration) but must not rename or remove existing entries. Appends are listed in the hand-off report.
- Changing a shared interface, a database table, or a decision in ARCHITECTURE.md requires a note to the PM thread first. The PM checks impact on the other threads and updates the docs.
- Database changes after T1 go through a Room migration with a version bump, coordinated by PM so two threads do not claim the same version.

## 2. Shared interfaces (defined in T1, implemented by the owning thread)

```kotlin
// core/model
enum class Prayer { FAJR, DHUHR, ASR, MAGHRIB, ISHA }
data class AppLocation(val latitude: Double, val longitude: Double, val name: String, val zoneId: ZoneId, val source: Source) { enum class Source { GPS, MANUAL } }
data class PrayerTimes(val date: LocalDate, val times: Map<Prayer, ZonedDateTime>, val sunrise: ZonedDateTime)
enum class OffsetDirection { BEFORE, AFTER }
data class AlertOffset(val direction: OffsetDirection, val minutes: Int)
@JvmInline value class WeekDays(val mask: Int) { fun contains(day: DayOfWeek): Boolean }
data class SoundRef(val id: Long, val displayName: String, val relativePath: String, val durationMs: Long?)
data class CustomAlert(val id: Long, val name: String, val prayer: Prayer, val offset: AlertOffset, val days: WeekDays, val sound: SoundRef, val enabled: Boolean)

// Owned by T2
interface LocationRepository { val location: Flow<AppLocation?>; suspend fun refreshFromGps(): Result<AppLocation>; suspend fun setManual(location: AppLocation) }
interface PrayerTimesRepository { fun observe(date: LocalDate): Flow<PrayerTimes?>; suspend fun getRange(from: LocalDate, days: Int): List<PrayerTimes>; suspend fun refresh() }

// Owned by T3
interface AudioImporter { suspend fun import(uris: List<Uri>, target: ImportTarget): List<ImportResult> }
sealed interface ImportTarget { data class AthanFolder(val prayer: Prayer) : ImportTarget; data object AlertLibrary : ImportTarget }
interface AthanSoundRepository { fun observe(prayer: Prayer): Flow<List<SoundRef>>; fun observeCounts(): Flow<Map<Prayer, Int>>; suspend fun delete(id: Long) }
interface RandomSoundPicker { suspend fun pick(prayer: Prayer): SoundRef? }
interface PreviewPlayer { val state: StateFlow<PreviewState>; fun play(sound: SoundRef); fun stop() }
object PlaybackContract { const val ACTION_PLAY_EVENT = "com.smartathan.PLAY_EVENT"; const val EXTRA_EVENT_KEY = "event_key" }

// Owned by T4
sealed interface ScheduledEvent { val key: String; val triggerAt: Instant }
interface EventPlanner { fun plan(now: Instant, window: Duration): List<ScheduledEvent> }
interface Rescheduler { suspend fun rescheduleAll(reason: String) }   // the ONLY entry point other threads call
interface PermissionStatusProvider { val status: StateFlow<PermissionStatus> }

// Owned by T5
interface AlertRepository { fun observeAll(): Flow<List<CustomAlert>>; suspend fun upsert(alert: CustomAlert): Long; suspend fun delete(id: Long); suspend fun setEnabled(id: Long, enabled: Boolean) }
interface AlertSoundRepository { fun observeAll(): Flow<List<SoundRef>>; suspend fun delete(id: Long): Result<Unit> }

// Owned by T1
interface SettingsRepository { val settings: Flow<AppSettings>; suspend fun update(transform: (AppSettings) -> AppSettings) }
```

Final signatures are fixed by T1-06. Any later change follows §1.

**Integration rule:** any thread that changes something affecting the schedule (alerts, settings, sounds added to an empty folder, location) calls `Rescheduler.rescheduleAll(reason)`. Nobody else calls `AlarmManager` directly.

## 3. Fakes for parallel work

T1 provides in-memory fakes for every interface in a `debug` Hilt module. A thread can build its screen against fakes before the real implementation lands. At integration (PM-03), the fakes are removed from the app graph and kept for tests only.

## 4. Branches and pull requests

- One branch per thread, `claude/<thread-topic>`, PR against `main`.
- Small PRs per task group; CI must be green; the PM thread reviews before the owner merges.
- Do not rebase shared branches; merge `main` into your branch when it moves.

## 5. Hand-off report (required with every PR)

1. Files created or modified.
2. Functionality implemented (task IDs).
3. Public interfaces exposed or consumed.
4. Configuration and manifest changes.
5. Permissions added.
6. Tests: what ran, results (implemented vs tested vs verified on device).
7. Known bugs and limitations.
8. Integration instructions for other threads.
