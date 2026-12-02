import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/coming_soon_card.dart';

/// Custom Alerts shell (T1-07). T5-02/T5-03 add the list and editor (M2).
class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.alertsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(Gaps.md),
        children: [
          ComingSoonCard(icon: Icons.notifications_active, message: l10n.alertsComingSoon, task: 'T5-02'),
        ],
      ),
    );
  }
}
