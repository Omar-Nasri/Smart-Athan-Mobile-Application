import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../theme/app_theme.dart';

/// Honest placeholder for a screen whose feature thread has not landed yet.
/// It states which task will deliver it instead of showing fake data.
class ComingSoonCard extends StatelessWidget {
  const ComingSoonCard({super.key, required this.icon, required this.message, required this.task});

  final IconData icon;
  final String message;

  /// Task ID(s) from docs/TASK_TRACKER.md, e.g. "T2-05".
  final String task;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Gaps.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: theme.colorScheme.secondaryContainer,
                  child: Icon(icon, color: theme.colorScheme.onSecondaryContainer),
                ),
                const SizedBox(width: Gaps.md),
                Expanded(
                  child: Text(l10n.inDevelopment, style: theme.textTheme.titleMedium),
                ),
                Chip(
                  label: Text(l10n.plannedFor(task)),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: Gaps.md),
            Text(message, style: theme.textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
