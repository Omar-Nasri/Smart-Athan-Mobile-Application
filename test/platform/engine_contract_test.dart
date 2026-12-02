import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_athan/core/models/prayer.dart';
import 'package:smart_athan/platform/android_background_engine.dart';
import 'package:smart_athan/platform/background_engine.dart';
import 'package:smart_athan/platform/engine_constants.dart';
import 'package:smart_athan/platform/pigeon/engine_api.g.dart';

const _prefix = 'dev.flutter.pigeon.smart_athan';
const _codec = EngineApi.pigeonChannelCodec;

/// Simulates the Kotlin side at the message-channel level, using the real
/// generated Pigeon codec, so the Dart half of the bridge is tested end to end.
class _NativeSimulator {
  _NativeSimulator(this.messenger);

  final TestDefaultBinaryMessenger messenger;
  int nativeContractVersion = EngineConstants.contractVersion;
  final calls = <String>[];

  void install() {
    void handle(String method, Object? Function(List<Object?> args) reply) {
      messenger.setMockMessageHandler('$_prefix.EngineApi.$method', (ByteData? data) async {
        final args = (_codec.decodeMessage(data) as List<Object?>?) ?? const [];
        calls.add(method);
        try {
          return _codec.encodeMessage(<Object?>[reply(args)]);
        } on PlatformException catch (e) {
          return _codec.encodeMessage(<Object?>[e.code, e.message, e.details]);
        }
      });
    }

    handle('handshake', (args) => EngineInfo(
          contractVersion: nativeContractVersion,
          sdkInt: 30,
          manufacturer: 'Xiaomi',
          model: 'Redmi Note 8 Pro',
          appVersionName: '1.0.0',
          appVersionCode: 1,
        ));
    handle('requestEcho', (args) {
      // Like Kotlin: call back into Dart on the EngineEvents channel.
      sendEvent('onEcho', [args[0]]);
      return null;
    });
    handle('replacePlan', (args) {
      final plan = args[0]! as SchedulePlan;
      return PlanResult(
        accepted: false,
        storedVersion: 0,
        eventCount: 0,
        armedCount: 0,
        errors: ['rejected v${plan.version} with ${plan.events.length} events'],
      );
    });
    handle('testFire', (args) => throw PlatformException(code: 'unimplemented', message: '${args[0]}:${args[1]}'));
    handle('readFireLog', (args) => <FireLogEntry>[
          FireLogEntry(eventKey: 'k', firedAtMs: args[0]! as int, outcome: 'played'),
        ]);
  }

  void sendEvent(String method, List<Object?> args) {
    messenger.handlePlatformMessage(
      '$_prefix.EngineEvents.$method',
      _codec.encodeMessage(args),
      (_) {},
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _NativeSimulator native;
  late AndroidBackgroundEngine engine;

  setUp(() {
    native = _NativeSimulator(TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger)..install();
    engine = AndroidBackgroundEngine();
  });
  tearDown(() => engine.dispose());

  test('handshake: Dart -> Kotlin with typed reply', () async {
    final info = await engine.handshake();
    expect(info.contractVersion, EngineConstants.contractVersion);
    expect(info.model, 'Redmi Note 8 Pro');
    expect(info.sdkInt, 30);
  });

  test('handshake fails loudly on a contract version mismatch', () async {
    native.nativeContractVersion = EngineConstants.contractVersion + 1;
    expect(engine.handshake(), throwsA(isA<EngineContractMismatch>()));
  });

  test('echo: Kotlin -> Dart callback completes the round trip', () async {
    final rtt = await engine.echo('token-1');
    expect(rtt, isA<Duration>());
    expect(native.calls, contains('requestEcho'));
  });

  test('echo times out when native never calls back', () async {
    native.messenger.setMockMessageHandler('$_prefix.EngineApi.requestEcho',
        (data) async => _codec.encodeMessage(<Object?>[null]));
    expect(engine.echo('lost', timeout: const Duration(milliseconds: 50)), throwsA(anything));
  });

  test('replacePlan: nested plan objects survive the codec', () async {
    final plan = SchedulePlan(
      version: 7,
      generatedAtMs: 1,
      validUntilMs: 2,
      audio: AudioSettings(stream: EngineConstants.streamAlarm, volume: 0.8, fadeInSeconds: 3, vibrate: true),
      events: [
        PlannedEvent(
          key: 'ATHAN:2026-12-03:FAJR',
          kind: EngineConstants.kindAthan,
          triggerAtMs: 1764730000000,
          prayer: Prayer.fajr.engineCode,
          title: 'الفجر',
          body: 'Fajr',
          candidatePaths: ['/a.mp3', '/b.mp3'],
        ),
      ],
    );
    final result = await engine.replacePlan(plan);
    expect(result.accepted, isFalse);
    expect(result.errors.single, 'rejected v7 with 1 events');
  });

  test('native errors arrive as PlatformException', () async {
    expect(
      engine.testFire(EngineConstants.kindAthan, Prayer.isha),
      throwsA(isA<PlatformException>()
          .having((e) => e.code, 'code', 'unimplemented')
          .having((e) => e.message, 'message', 'ATHAN:ISHA')),
    );
  });

  test('readFireLog sends UTC epoch milliseconds', () async {
    final since = DateTime.utc(2026, 12, 1);
    final log = await engine.readFireLog(since);
    expect(log.single.firedAtMs, since.millisecondsSinceEpoch);
  });

  test('native events are exposed as streams', () async {
    final next = engine.playback.first;
    native.sendEvent('onPlaybackStateChanged', [PlaybackState(isPlaying: true, positionMs: 1200, prayer: 'FAJR')]);
    final state = await next;
    expect(state.isPlaying, isTrue);
    expect(state.positionMs, 1200);
  });

  test('constants match pigeons/engine_constants.json (shared with Kotlin)', () {
    final json = jsonDecode(File('pigeons/engine_constants.json').readAsStringSync()) as Map<String, dynamic>;
    Set<String> set(String k) => (json[k] as List<dynamic>).cast<String>().toSet();
    expect(json['contractVersion'], EngineConstants.contractVersion);
    expect(set('kinds'), EngineConstants.kinds);
    expect(set('prayers'), EngineConstants.prayers);
    expect(set('prayers'), Prayer.values.map((p) => p.engineCode).toSet());
    expect(set('outcomes'), EngineConstants.outcomes);
    expect(set('permissionStates'), EngineConstants.permissionStates);
    expect(set('streams'), EngineConstants.streams);
  });
}
