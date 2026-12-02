import 'package:go_router/go_router.dart';

import '../../features/alerts/ui/alerts_screen.dart';
import '../../features/athan_sounds/ui/athan_sounds_screen.dart';
import '../../features/prayer_times/ui/home_screen.dart';
import '../../features/settings/ui/settings_screen.dart';
import 'app_shell.dart';

/// Route paths. Feature threads append routes (e.g. `/athan/:prayer`,
/// `/alerts/edit/:id`) under the matching branch; they do not rename these.
abstract final class AppRoutes {
  static const home = '/';
  static const athan = '/athan';
  static const alerts = '/alerts';
  static const settings = '/settings';
}

/// One branch per bottom-navigation tab; each keeps its own back stack.
///
/// Pages use [NoTransitionPage] for tab roots. Pushed screens should use
/// `pageBuilder` with material_ui's `MaterialPage` so they pick up the app's
/// page transitions (go_router's default builder still uses the legacy
/// flutter/material library).
GoRouter buildRouter() => GoRouter(
      initialLocation: AppRoutes.home,
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => AppShell(shell: shell),
          branches: [
            StatefulShellBranch(routes: [
              GoRoute(
                path: AppRoutes.home,
                pageBuilder: (context, state) => const NoTransitionPage(child: HomeScreen()),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: AppRoutes.athan,
                pageBuilder: (context, state) => const NoTransitionPage(child: AthanSoundsScreen()),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: AppRoutes.alerts,
                pageBuilder: (context, state) => const NoTransitionPage(child: AlertsScreen()),
              ),
            ]),
            StatefulShellBranch(routes: [
              GoRoute(
                path: AppRoutes.settings,
                pageBuilder: (context, state) => const NoTransitionPage(child: SettingsScreen()),
              ),
            ]),
          ],
        ),
      ],
    );
