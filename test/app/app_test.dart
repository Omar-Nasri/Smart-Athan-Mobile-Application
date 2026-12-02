import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_athan/core/settings/settings_keys.dart';
import 'package:smart_athan/core/settings/settings_store.dart';

import '../helpers/test_app.dart';

void main() {
  testWidgets('app launches on Home with four tabs', (tester) async {
    await pumpApp(tester);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));
    expect(find.text('Smart Athan'), findsOneWidget);
    expect(find.text('Prayer times'), findsOneWidget);
    // No fake prayer times are shown before T2 lands.
    expect(find.text('--:--'), findsNWidgets(5));
  });

  testWidgets('bottom navigation opens every screen', (tester) async {
    await pumpApp(tester);
    for (final (tab, title) in [
      ('Athan', 'Athan sounds'),
      ('Alerts', 'Custom alerts'),
      ('Settings', 'Settings'),
      ('Home', 'Prayer times'),
    ]) {
      await tester.tap(find.descendant(of: find.byType(NavigationBar), matching: find.text(tab)));
      await settle(tester);
      expect(find.text(title), findsWidgets, reason: 'tab $tab');
    }
  });

  testWidgets('switching to Arabic mirrors the layout and is persisted', (tester) async {
    final db = await pumpApp(tester);
    await tester.tap(find.text('Settings'));
    await settle(tester);

    await tester.tap(find.text('العربية'));
    await settle(tester);

    expect(find.text('الإعدادات'), findsWidgets);
    final context = tester.element(find.byType(NavigationBar));
    expect(Directionality.of(context), TextDirection.rtl);
    // In RTL the first tab (Home) is on the right.
    final home = tester.getCenter(find.text('الرئيسية'));
    final settings = tester.getCenter(find.text('الإعدادات').last);
    expect(home.dx, greaterThan(settings.dx));

    final stored = await tester.runAsync(() => SettingsStore(db.settingsDao).read<String>(SettingsKeys.language));
    expect(stored, 'ar');

    await tester.tap(find.text('English'));
    await settle(tester);
    expect(Directionality.of(tester.element(find.byType(NavigationBar))), TextDirection.ltr);
  });

  testWidgets('saved language is applied on start', (tester) async {
    final db = await pumpApp(tester);
    await tester.runAsync(() => SettingsStore(db.settingsDao).write(SettingsKeys.language, 'ar'));
    await settle(tester);
    expect(find.text('مواقيت الصلاة'), findsOneWidget);
    expect(find.text('الفجر'), findsOneWidget);
  });

  testWidgets('settings shows the engine bridge status', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('Settings'));
    await settle(tester);
    await tester.scrollUntilVisible(find.byKey(const Key('engine-diagnostics')), 200);
    await settle(tester);
    expect(find.text('Connected'), findsOneWidget);
    expect(find.text('Contract version 1'), findsOneWidget);
  });
}
