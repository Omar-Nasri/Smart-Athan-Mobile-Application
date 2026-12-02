import '../core/models/prayer.dart';
import 'pigeon/engine_api.g.dart';

export 'pigeon/engine_api.g.dart'
    show
        AudioSettings,
        EngineInfo,
        EngineStatus,
        FireLogEntry,
        PermissionStatus,
        PlanResult,
        PlannedEvent,
        PlaybackState,
        SchedulePlan;

/// Platform-neutral access to the background engine (ARCHITECTURE §2 rule 6).
///
/// App code uses only this interface. Android: [AndroidBackgroundEngine]
/// (Kotlin via Pigeon). Tests and screens under development: the fake in
/// lib/fakes/. A future iOS engine would implement the same interface.
///
/// Only `ScheduleSync` (T5) may call [replacePlan] (INTEGRATION_GUIDE §2.2).
abstract interface class BackgroundEngine {
  /// Verifies the bridge and the contract version. Throws
  /// [EngineContractMismatch] when Dart and native disagree.
  Future<EngineInfo> handshake();

  /// Sends [token] to native and waits until native calls back with it.
  /// Returns the round-trip time. Proves Kotlin -> Dart delivery works.
  Future<Duration> echo(String token, {Duration timeout = const Duration(seconds: 5)});

  Future<PlanResult> replacePlan(SchedulePlan plan);
  Future<EngineStatus> status();
  Future<PermissionStatus> permissions();

  Future<void> openExactAlarmSettings();
  Future<void> requestNotificationPermission();
  Future<void> requestIgnoreBatteryOptimizations();
  Future<void> openOemAutostartSettings();

  Future<void> stopPlayback();

  /// Diagnostics: fire [kind] (see EngineConstants.kinds) for [prayer] now.
  Future<void> testFire(String kind, Prayer prayer);
  Future<List<FireLogEntry>> readFireLog(DateTime since);

  /// Events pushed by native while the app is running.
  Stream<PlaybackState> get playback;
  Stream<PermissionStatus> get permissionChanges;
  Stream<FireLogEntry> get firedEvents;
}

class EngineContractMismatch implements Exception {
  EngineContractMismatch({required this.dart, required this.native});

  final int dart;
  final int native;

  @override
  String toString() => 'Engine contract mismatch: Dart v$dart, native v$native';
}
