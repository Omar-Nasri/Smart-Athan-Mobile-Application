// Pigeon contract between the Flutter app (Dart) and the native Android
// engine (Kotlin). See docs/ARCHITECTURE.md §8 and docs/INTEGRATION_GUIDE.md §2.2.
//
// This file is the single source of truth for the bridge. It is FROZEN after
// T1: any change needs a PM review, a bump of [engineContractVersion] below and
// matching Dart + Kotlin updates in one PR.
//
// Regenerate after editing:
//   dart run pigeon --input pigeons/engine_api.dart
//
// Conventions:
// - All instants are UTC epoch milliseconds (int).
// - File paths are absolute paths inside the app's private audio directory.
// - Text shown to the user (notification titles/bodies) is already localised
//   by Dart; Kotlin displays it as-is.
// - `kind`, `prayer`, `outcome` and `stream` are strings so that Kotlin can
//   validate and reject unknown values instead of failing to decode a plan.
//   The allowed values are listed next to each field and mirrored as
//   constants in lib/platform/engine_constants.dart and
//   android/.../engine/EngineConstants.kt.
import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/platform/pigeon/engine_api.g.dart',
    dartOptions: DartOptions(),
    kotlinOut:
        'android/app/src/main/kotlin/com/smartathan/engine/EngineApi.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'com.smartathan.engine',
      errorClassName: 'EngineFlutterError',
    ),
    dartPackageName: 'smart_athan',
  ),
)

// ---------------------------------------------------------------------------
// Schedule plan (Dart -> Kotlin)
// ---------------------------------------------------------------------------

/// Audio settings snapshot sent with every plan, used by the Kotlin
/// PlaybackService when an event fires.
class AudioSettings {
  AudioSettings({
    required this.stream,
    required this.volume,
    required this.fadeInSeconds,
    required this.vibrate,
    this.maxPlaySeconds,
  });

  /// "alarm" (default, USAGE_ALARM) or "media" (USAGE_MEDIA).
  String stream;

  /// 0.0 – 1.0, applied to the player (not the system volume).
  double volume;

  /// 0 disables fade-in.
  int fadeInSeconds;

  bool vibrate;

  /// null = play the full recording (default, owner decision Q7).
  int? maxPlaySeconds;
}

/// One event the engine must fire.
class PlannedEvent {
  PlannedEvent({
    required this.key,
    required this.kind,
    required this.triggerAtMs,
    required this.prayer,
    required this.title,
    required this.body,
    required this.candidatePaths,
  });

  /// Unique and stable, e.g. "ATHAN:2026-12-03:FAJR" or "ALERT:42:2026-12-03".
  String key;

  /// "ATHAN" | "ALERT" | "EMPTY_FOLDER_NOTICE".
  String kind;

  int triggerAtMs;

  /// "FAJR" | "DHUHR" | "ASR" | "MAGHRIB" | "ISHA".
  String prayer;

  String title;
  String body;

  /// ATHAN: every file of the prayer's folder (>= 1); Kotlin picks one at
  /// random at fire time. ALERT: exactly one file. EMPTY_FOLDER_NOTICE: empty.
  List<String> candidatePaths;
}

/// The complete schedule for the next 30 days. Replaces the previous plan
/// as one transaction (ARCHITECTURE §6.2).
class SchedulePlan {
  SchedulePlan({
    required this.version,
    required this.generatedAtMs,
    required this.validUntilMs,
    required this.audio,
    required this.events,
  });

  /// Strictly increasing. Re-sending the stored version is a no-op.
  int version;
  int generatedAtMs;
  int validUntilMs;
  AudioSettings audio;
  List<PlannedEvent> events;
}

/// Acknowledgement of [EngineApi.replacePlan]. Dart treats the sync as
/// successful only when [accepted] is true.
class PlanResult {
  PlanResult({
    required this.accepted,
    required this.storedVersion,
    required this.eventCount,
    required this.armedCount,
    this.nextTriggerAtMs,
    required this.errors,
  });

  bool accepted;

  /// Version of the plan that is stored after this call (the new one when
  /// accepted, the previous one when rejected; 0 when none).
  int storedVersion;
  int eventCount;
  int armedCount;
  int? nextTriggerAtMs;
  List<String> errors;
}

// ---------------------------------------------------------------------------
// Status and diagnostics (Kotlin -> Dart, as return values)
// ---------------------------------------------------------------------------

/// Answer to [EngineApi.handshake]: proves the bridge works and tells Dart
/// which contract and Android version it is talking to.
class EngineInfo {
  EngineInfo({
    required this.contractVersion,
    required this.sdkInt,
    required this.manufacturer,
    required this.model,
    required this.appVersionName,
    required this.appVersionCode,
  });

  int contractVersion;
  int sdkInt;
  String manufacturer;
  String model;
  String appVersionName;
  int appVersionCode;
}

class FireLogEntry {
  FireLogEntry({
    required this.eventKey,
    required this.firedAtMs,
    required this.outcome,
    this.soundPath,
    this.playedPositionMs,
  });

  String eventKey;
  int firedAtMs;

  /// "played" | "stopped_by_user" | "empty" | "file_missing" |
  /// "skipped_late" | "interrupted" | "failed".
  String outcome;
  String? soundPath;

  /// Playback position reached, used by the device reliability test (T4-11).
  int? playedPositionMs;
}

class EngineStatus {
  EngineStatus({
    required this.storedPlanVersion,
    this.planGeneratedAtMs,
    this.planValidUntilMs,
    required this.eventCount,
    required this.armedCount,
    this.nextEventKey,
    this.nextTriggerAtMs,
    required this.exactAlarmDegraded,
    this.lastFire,
  });

  /// 0 when no plan has ever been stored.
  int storedPlanVersion;
  int? planGeneratedAtMs;
  int? planValidUntilMs;
  int eventCount;
  int armedCount;
  String? nextEventKey;
  int? nextTriggerAtMs;
  bool exactAlarmDegraded;
  FireLogEntry? lastFire;
}

/// "granted" | "denied" | "not_required" (the API level has no such
/// permission) | "unknown" (not determined yet).
class PermissionStatus {
  PermissionStatus({
    required this.notifications,
    required this.exactAlarm,
    required this.ignoringBatteryOptimizations,
    required this.oemAutostartSettingsAvailable,
    required this.manufacturer,
    required this.sdkInt,
  });

  String notifications;
  String exactAlarm;
  String ignoringBatteryOptimizations;

  /// True when an OEM autostart screen (MIUI, EMUI, ColorOS…) can be opened.
  bool oemAutostartSettingsAvailable;
  String manufacturer;
  int sdkInt;
}

class PlaybackState {
  PlaybackState({
    required this.isPlaying,
    this.eventKey,
    this.kind,
    this.prayer,
    this.soundPath,
    required this.positionMs,
    this.durationMs,
  });

  bool isPlaying;
  String? eventKey;
  String? kind;
  String? prayer;
  String? soundPath;
  int positionMs;
  int? durationMs;
}

// ---------------------------------------------------------------------------
// APIs
// ---------------------------------------------------------------------------

/// Dart -> Kotlin. Implemented by EngineApiImpl.kt (T4).
@HostApi()
abstract class EngineApi {
  /// Bridge check. Dart sends its contract version; Kotlin answers with its
  /// own plus device facts. Dart refuses to sync plans on a version mismatch.
  EngineInfo handshake(int dartContractVersion);

  /// Asks Kotlin to call [EngineEvents.onEcho] with [token]. Used by the
  /// Kotlin -> Dart communication test and the diagnostics screen.
  void requestEcho(String token);

  /// Validate -> persist in one transaction -> arm. The previous plan is kept
  /// on any failure (ARCHITECTURE §6.2).
  PlanResult replacePlan(SchedulePlan plan);

  EngineStatus getStatus();

  PermissionStatus getPermissionStatus();

  /// API 31+: opens the "Alarms & reminders" setting.
  void openExactAlarmSettings();

  /// API 33+: shows the notification permission prompt.
  void requestNotificationPermission();

  void requestIgnoreBatteryOptimizations();

  /// Best effort: MIUI, EMUI, ColorOS… autostart screens.
  void openOemAutostartSettings();

  void stopPlayback();

  /// Diagnostics: fires an event of [kind] for [prayer] now, through the
  /// real alarm -> service -> audio path.
  void testFire(String kind, String prayer);

  List<FireLogEntry> readFireLog(int sinceMs);
}

/// Kotlin -> Dart. Delivered only while the Flutter engine is running.
@FlutterApi()
abstract class EngineEvents {
  void onEcho(String token);

  void onPlaybackStateChanged(PlaybackState state);

  void onPermissionChanged(PermissionStatus status);

  void onEventFired(FireLogEntry entry);
}
