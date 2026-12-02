import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/providers.dart';
import '../../../core/theme/app_theme.dart';
import 'engine_diagnostics.dart';

/// Settings shell (T1-07): language and theme work now; T5-06 adds Athan,
/// location, audio, permission and background settings.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final language = ref.watch(localeProvider).value?.languageCode;
    final themeMode = ref.watch(themeModeProvider).value ?? ThemeMode.system;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(Gaps.md),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(Gaps.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.settingsLanguage, style: theme.textTheme.titleMedium),
                  const SizedBox(height: Gaps.sm),
                  SegmentedButton<String>(
                    key: const Key('language-selector'),
                    segments: [
                      ButtonSegment(value: 'system', label: Text(l10n.languageSystem)),
                      ButtonSegment(value: 'en', label: Text(l10n.languageEnglish)),
                      ButtonSegment(value: 'ar', label: Text(l10n.languageArabic)),
                    ],
                    selected: {language ?? 'system'},
                    showSelectedIcon: false,
                    onSelectionChanged: (s) =>
                        setLanguage(ref, s.single == 'system' ? null : s.single),
                  ),
                  const SizedBox(height: Gaps.lg),
                  Text(l10n.settingsTheme, style: theme.textTheme.titleMedium),
                  const SizedBox(height: Gaps.sm),
                  SegmentedButton<ThemeMode>(
                    segments: [
                      ButtonSegment(value: ThemeMode.system, label: Text(l10n.themeSystem)),
                      ButtonSegment(value: ThemeMode.light, label: Text(l10n.themeLight)),
                      ButtonSegment(value: ThemeMode.dark, label: Text(l10n.themeDark)),
                    ],
                    selected: {themeMode},
                    showSelectedIcon: false,
                    onSelectionChanged: (s) => setThemeMode(ref, s.single),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Gaps.md),
          Card(
            child: ListTile(
              leading: Icon(Icons.calculate_outlined, color: theme.colorScheme.primary),
              title: Text(l10n.settingsMethod),
              subtitle: Text(l10n.methodUmmAlQura),
            ),
          ),
          const SizedBox(height: Gaps.md),
          const EngineDiagnosticsCard(),
        ],
      ),
    );
  }
}
