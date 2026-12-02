// Runs on an Android emulator or device (CI: API 24 and 30):
//   flutter test integration_test
//
// Exercises the REAL Kotlin side of the Pigeon bridge (EngineApiImpl), not a
// simulator: Dart -> Kotlin calls, Kotlin -> Dart events, error mapping, and
// a launch of the full app with the real database and engine.
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_athan/app.dart';
import 'package:smart_athan/core/models/prayer.dart';
import 'package:smart_athan/platform/android_background_engine.dart';
import 'package:smart_athan/platform/background_engine.dart';
import 'package:smart_athan/platform/engine_constants.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Pigeon bridge against the real Kotlin engine', () {
    late AndroidBackgroundEngine engine;
    setUp(() => engine = AndroidBackgroundEngine());
    tearDown(() => engine.dispose());

    testWidgets('handshake (Dart -> Kotlin) returns contract and device info', (tester) async {
      final info = await engine.handshake();
      expect(info.contractVersion, EngineConstants.contractVersion);
      expect(info.sdkInt, greaterThanOrEqualTo(24));
      expect(info.appVersionName, isNotEmpty);
      debugPrint('Engine: ${info.manufacturer} ${info.model}, API ${info.sdkInt}');
    });

    testWidgets('echo (Kotlin -> Dart) completes the round trip', (tester) async {
      final rtt = await engine.echo('integration-${DateTime.now().microsecondsSinceEpoch}');
      expect(rtt, lessThan(const Duration(seconds: 5)));
    });

    testWidgets('replacePlan is rejected honestly until T4 exists', (tester) async {
      final result = await engine.replacePlan(SchedulePlan(
        version: 1,
        generatedAtMs: DateTime.now().millisecondsSinceEpoch,
        validUntilMs: DateTime.now().add(EngineConstants.planHorizon).millisecondsSinceEpoch,
        audio: AudioSettings(stream: EngineConstants.streamAlarm, volume: 1, fadeInSeconds: 0, vibrate: false),
        events: [
          PlannedEvent(
            key: 'ATHAN:2030-01-01:FAJR',
            kind: EngineConstants.kindAthan,
            triggerAtMs: DateTime.utc(2030).millisecondsSinceEpoch,
            prayer: Prayer.fajr.engineCode,
            title: 'Fajr',
            body: 'الفجر',
            candidatePaths: const ['/data/user/0/com.smartathan/files/audio/athan/fajr/a.mp3'],
          ),
        ],
      ));
      expect(result.accepted, isFalse);
      expect(result.armedCount, 0);
      expect(result.errors, isNotEmpty);

      final status = await engine.status();
      expect(status.storedPlanVersion, 0);
      expect(status.armedCount, 0);
    });

    testWidgets('permissions report the real API level and "unknown" states', (tester) async {
      final p = await engine.permissions();
      expect(p.sdkInt, greaterThanOrEqualTo(24));
      expect(EngineConstants.permissionStates, contains(p.notifications));
    });

    testWidgets('unimplemented Kotlin calls surface as PlatformException', (tester) async {
      await expectLater(
        engine.testFire(EngineConstants.kindAthan, Prayer.fajr),
        throwsA(isA<PlatformException>().having((e) => e.code, 'code', 'unimplemented')),
      );
    });
  });

  testWidgets('full app launches with the real database and engine', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SmartAthanApp()));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationBar), findsOneWidget);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byKey(const Key('engine-diagnostics')), 200);
    await tester.pumpAndSettle(const Duration(milliseconds: 500));
    expect(find.byIcon(Icons.check_circle), findsOneWidget, reason: 'diagnostics should show Connected');
  });
}
