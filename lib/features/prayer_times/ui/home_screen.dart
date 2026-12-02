import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/models/prayer.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/coming_soon_card.dart';
import '../../../core/widgets/geometric_header.dart';
import '../../../core/widgets/prayer_names.dart';

/// Home shell (T1-07). T2-05 fills it with real Umm Al-Qura times, the next
/// prayer and the countdown. No times are shown until then.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final onHeader = theme.colorScheme.brightness == Brightness.light
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onPrimaryContainer;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          GeometricHeader(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(l10n.appTitle,
                    style: theme.textTheme.headlineMedium
                        ?.copyWith(color: onHeader, fontWeight: FontWeight.w600)),
                const SizedBox(height: Gaps.xs),
                Text(l10n.homeTitle,
                    style: theme.textTheme.titleMedium?.copyWith(color: onHeader.withValues(alpha: 0.85))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(Gaps.md),
            child: Column(
              children: [
                ComingSoonCard(
                  icon: Icons.access_time,
                  message: l10n.homeComingSoon,
                  task: 'T2-05',
                ),
                const SizedBox(height: Gaps.md),
                Card(
                  child: Column(
                    children: [
                      for (final p in Prayer.values)
                        ListTile(
                          leading: Icon(Icons.mosque_outlined, color: theme.colorScheme.primary),
                          title: Text(l10n.prayerName(p)),
                          trailing: Text('--:--', style: theme.textTheme.titleMedium),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
