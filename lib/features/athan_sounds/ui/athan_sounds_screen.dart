import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/coming_soon_card.dart';

/// Athan Sounds shell (T1-07). T3-05 adds the five folders, import and preview.
class AthanSoundsScreen extends StatelessWidget {
  const AthanSoundsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.athanTitle)),
      body: ListView(
        padding: const EdgeInsets.all(Gaps.md),
        children: [
          ComingSoonCard(icon: Icons.library_music, message: l10n.athanComingSoon, task: 'T3-05'),
        ],
      ),
    );
  }
}
