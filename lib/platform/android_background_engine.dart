import 'dart:async';

import '../core/models/prayer.dart';
import 'background_engine.dart';
import 'engine_constants.dart';
import 'pigeon/engine_api.g.dart';

/// Android implementation of [BackgroundEngine] on top of the Pigeon bridge.
///
/// T1 provides the bridge (handshake, echo, event streams) and plain
/// forwarding. T4-08 owns this file from now on: native results are passed
/// through unchanged, so whatever the Kotlin engine reports is what Dart sees
/// (today: plans are rejected, nothing is armed, permissions "unknown").
class AndroidBackgroundEngine implements BackgroundEngine, EngineEvents {
  AndroidBackgroundEngine({EngineApi? api}) : _api = api ?? EngineApi() {
    EngineEvents.setUp(this);
  }

  final EngineApi _api;
  final _pendingEchoes = <String, Completer<void>>{};
  final _playback = StreamController<PlaybackState>.broadcast();
  final _permissions = StreamController<PermissionStatus>.broadcast();
  final _fired = StreamController<FireLogEntry>.broadcast();

  /// Stops receiving native events. Call when the engine is no longer used.
  void dispose() {
    EngineEvents.setUp(null);
    _playback.close();
    _permissions.close();
    _fired.close();
  }

  // ---- Dart -> Kotlin ------------------------------------------------------

  @override
  Future<EngineInfo> handshake() async {
    final info = await _api.handshake(EngineConstants.contractVersion);
    if (info.contractVersion != EngineConstants.contractVersion) {
      throw EngineContractMismatch(
        dart: EngineConstants.contractVersion,
        native: info.contractVersion,
      );
    }
    return info;
  }

  @override
  Future<Duration> echo(String token, {Duration timeout = const Duration(seconds: 5)}) async {
    final completer = Completer<void>();
    _pendingEchoes[token] = completer;
    final watch = Stopwatch()..start();
    try {
      await _api.requestEcho(token);
      await completer.future.timeout(timeout);
      return watch.elapsed;
    } finally {
      _pendingEchoes.remove(token);
    }
  }

  @override
  Future<PlanResult> replacePlan(SchedulePlan plan) => _api.replacePlan(plan);

  @override
  Future<EngineStatus> status() => _api.getStatus();

  @override
  Future<PermissionStatus> permissions() => _api.getPermissionStatus();

  @override
  Future<void> openExactAlarmSettings() => _api.openExactAlarmSettings();

  @override
  Future<void> requestNotificationPermission() => _api.requestNotificationPermission();

  @override
  Future<void> requestIgnoreBatteryOptimizations() => _api.requestIgnoreBatteryOptimizations();

  @override
  Future<void> openOemAutostartSettings() => _api.openOemAutostartSettings();

  @override
  Future<void> stopPlayback() => _api.stopPlayback();

  @override
  Future<void> testFire(String kind, Prayer prayer) => _api.testFire(kind, prayer.engineCode);

  @override
  Future<List<FireLogEntry>> readFireLog(DateTime since) =>
      _api.readFireLog(since.toUtc().millisecondsSinceEpoch);

  @override
  Stream<PlaybackState> get playback => _playback.stream;

  @override
  Stream<PermissionStatus> get permissionChanges => _permissions.stream;

  @override
  Stream<FireLogEntry> get firedEvents => _fired.stream;

  // ---- Kotlin -> Dart (EngineEvents) ----------------------------------------

  @override
  void onEcho(String token) => _pendingEchoes[token]?.complete();

  @override
  void onPlaybackStateChanged(PlaybackState state) => _playback.add(state);

  @override
  void onPermissionChanged(PermissionStatus status) => _permissions.add(status);

  @override
  void onEventFired(FireLogEntry entry) => _fired.add(entry);
}
