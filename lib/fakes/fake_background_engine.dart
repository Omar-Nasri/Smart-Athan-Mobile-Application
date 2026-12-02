import 'dart:async';

import '../core/models/prayer.dart';
import '../platform/background_engine.dart';
import '../platform/engine_constants.dart';

/// Records plans and applies the same basic acceptance rules as the real
/// engine's contract (higher version wins, same version is a no-op).
/// Set [rejectNextWith] to simulate a native rejection.
class FakeBackgroundEngine implements BackgroundEngine {
  final List<SchedulePlan> plans = [];
  final List<String> calls = [];
  List<String>? rejectNextWith;
  SchedulePlan? _stored;

  final _playback = StreamController<PlaybackState>.broadcast();
  final _permissions = StreamController<PermissionStatus>.broadcast();
  final _fired = StreamController<FireLogEntry>.broadcast();

  /// Test helpers to push native-style events.
  void emitPlayback(PlaybackState s) => _playback.add(s);
  void emitPermission(PermissionStatus s) => _permissions.add(s);
  void emitFired(FireLogEntry e) => _fired.add(e);

  @override
  Future<EngineInfo> handshake() async => EngineInfo(
        contractVersion: EngineConstants.contractVersion,
        sdkInt: 0,
        manufacturer: 'fake',
        model: 'FakeBackgroundEngine',
        appVersionName: '0.0.0',
        appVersionCode: 0,
      );

  @override
  Future<Duration> echo(String token, {Duration timeout = const Duration(seconds: 5)}) async =>
      Duration.zero;

  @override
  Future<PlanResult> replacePlan(SchedulePlan plan) async {
    plans.add(plan);
    final stored = _stored;
    final reject = rejectNextWith;
    if (reject != null) {
      rejectNextWith = null;
      return _result(false, reject);
    }
    if (stored != null && plan.version < stored.version) {
      return _result(false, ['version ${plan.version} is older than stored ${stored.version}']);
    }
    _stored = plan;
    return _result(true, const []);
  }

  PlanResult _result(bool accepted, List<String> errors) {
    final events = [...?_stored?.events]..sort((a, b) => a.triggerAtMs.compareTo(b.triggerAtMs));
    return PlanResult(
      accepted: accepted,
      storedVersion: _stored?.version ?? 0,
      eventCount: events.length,
      armedCount: events.length < 20 ? events.length : 20,
      nextTriggerAtMs: events.isEmpty ? null : events.first.triggerAtMs,
      errors: errors,
    );
  }

  @override
  Future<EngineStatus> status() async => EngineStatus(
        storedPlanVersion: _stored?.version ?? 0,
        planGeneratedAtMs: _stored?.generatedAtMs,
        planValidUntilMs: _stored?.validUntilMs,
        eventCount: _stored?.events.length ?? 0,
        armedCount: 0,
        exactAlarmDegraded: false,
      );

  @override
  Future<PermissionStatus> permissions() async => PermissionStatus(
        notifications: EngineConstants.permissionUnknown,
        exactAlarm: EngineConstants.permissionUnknown,
        ignoringBatteryOptimizations: EngineConstants.permissionUnknown,
        oemAutostartSettingsAvailable: false,
        manufacturer: 'fake',
        sdkInt: 0,
      );

  @override
  Future<void> openExactAlarmSettings() async => calls.add('openExactAlarmSettings');

  @override
  Future<void> requestNotificationPermission() async => calls.add('requestNotificationPermission');

  @override
  Future<void> requestIgnoreBatteryOptimizations() async =>
      calls.add('requestIgnoreBatteryOptimizations');

  @override
  Future<void> openOemAutostartSettings() async => calls.add('openOemAutostartSettings');

  @override
  Future<void> stopPlayback() async => calls.add('stopPlayback');

  @override
  Future<void> testFire(String kind, Prayer prayer) async =>
      calls.add('testFire:$kind:${prayer.engineCode}');

  @override
  Future<List<FireLogEntry>> readFireLog(DateTime since) async => const [];

  @override
  Stream<PlaybackState> get playback => _playback.stream;

  @override
  Stream<PermissionStatus> get permissionChanges => _permissions.stream;

  @override
  Stream<FireLogEntry> get firedEvents => _fired.stream;
}
