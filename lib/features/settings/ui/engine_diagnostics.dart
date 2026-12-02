import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/providers.dart';
import '../../../platform/background_engine.dart';

/// Result of a live bridge check against the native engine.
class EngineDiagnostics {
  const EngineDiagnostics({required this.info, required this.echoRoundTrip, required this.status});

  final EngineInfo info;
  final Duration echoRoundTrip;
  final EngineStatus status;
}

/// Runs handshake (Dart -> Kotlin), echo (Kotlin -> Dart) and status.
final engineDiagnosticsProvider = FutureProvider.autoDispose<EngineDiagnostics>((ref) async {
  final engine = ref.watch(backgroundEngineProvider);
  final info = await engine.handshake();
  final rtt = await engine.echo('diag-${DateTime.now().microsecondsSinceEpoch}');
  final status = await engine.status();
  return EngineDiagnostics(info: info, echoRoundTrip: rtt, status: status);
});

/// Settings card that shows whether the Flutter <-> Kotlin bridge works on
/// this device. Used in the T4-11 reliability checklist.
class EngineDiagnosticsCard extends ConsumerWidget {
  const EngineDiagnosticsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final diag = ref.watch(engineDiagnosticsProvider);

    Widget row(IconData icon, String title, String? subtitle, {Color? color}) => ListTile(
          leading: Icon(icon, color: color),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle),
        );

    return Card(
      key: const Key('engine-diagnostics'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            title: Text(l10n.diagnosticsTitle, style: theme.textTheme.titleMedium),
            trailing: TextButton(
              onPressed: () => ref.invalidate(engineDiagnosticsProvider),
              child: Text(l10n.diagnosticsRetry),
            ),
          ),
          ...switch (diag) {
            AsyncData(:final value) => [
                row(Icons.check_circle, l10n.diagnosticsConnected,
                    l10n.diagnosticsContract(value.info.contractVersion),
                    color: theme.colorScheme.primary),
                row(Icons.phone_android, value.info.model,
                    l10n.diagnosticsDevice(
                        value.info.manufacturer, value.info.model, value.info.sdkInt)),
                row(Icons.swap_horiz, l10n.diagnosticsEcho,
                    l10n.diagnosticsEchoOk(value.echoRoundTrip.inMilliseconds),
                    color: theme.colorScheme.primary),
                row(Icons.alarm_off, l10n.diagnosticsScheduling, l10n.diagnosticsSchedulingPending),
              ],
            AsyncError(:final error) => [
                row(Icons.error_outline, l10n.diagnosticsFailed, '$error',
                    color: theme.colorScheme.error),
              ],
            _ => [
                row(Icons.hourglass_empty, l10n.diagnosticsChecking, null),
              ],
          },
        ],
      ),
    );
  }
}
