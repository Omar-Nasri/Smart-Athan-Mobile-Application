@Tags(['screenshots'])
library;

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_athan/core/settings/settings_keys.dart';
import 'package:smart_athan/core/settings/settings_store.dart';

import '../helpers/test_app.dart';

/// Renders the T1 shell at the Redmi Note 8 Pro's resolution (1080 x 2340)
/// for the owner's theme review (T1-06). Output: docs/screenshots/t1/.
Future<void> _loadFonts() async {
  final plex = FontLoader('IBMPlexSansArabic');
  for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    plex.addFont(rootBundle.load('assets/fonts/IBMPlexSansArabic-$w.ttf'));
  }
  await plex.load();
  final icons = FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

void main() {
  setUpAll(_loadFonts);

  Future<void> shot(
    WidgetTester tester,
    String name, {
    required String language,
    required String theme,
    String? tab,
  }) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    // Seed settings before the app starts watching them.
    final db = newTestDatabase();
    await tester.runAsync(() async {
      final store = SettingsStore(db.settingsDao);
      await store.write(SettingsKeys.language, language);
      await store.write(SettingsKeys.theme, theme);
    });
    await pumpApp(tester, db: db);
    if (tab != null) {
      await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(tab)));
      await settle(tester);
    }
    await expectLater(find.byType(MaterialApp), matchesGoldenFile('../../docs/screenshots/t1/$name.png'));
  }

  testWidgets('home en light', (t) => shot(t, 'home_en_light', language: 'en', theme: 'light'));
  testWidgets('home ar light', (t) => shot(t, 'home_ar_light', language: 'ar', theme: 'light'));
  testWidgets('home en dark', (t) => shot(t, 'home_en_dark', language: 'en', theme: 'dark'));
  testWidgets('home ar dark', (t) => shot(t, 'home_ar_dark', language: 'ar', theme: 'dark'));
  testWidgets('athan en light', (t) => shot(t, 'athan_en_light', language: 'en', theme: 'light', tab: 'Athan'));
  testWidgets('settings en light',
      (t) => shot(t, 'settings_en_light', language: 'en', theme: 'light', tab: 'Settings'));
  testWidgets('settings ar dark',
      (t) => shot(t, 'settings_ar_dark', language: 'ar', theme: 'dark', tab: 'الإعدادات'));
}
