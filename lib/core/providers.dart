import 'dart:io' show Platform;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../fakes/fake_background_engine.dart';
import '../platform/android_background_engine.dart';
import '../platform/background_engine.dart';
import 'database/app_database.dart';
import 'settings/settings_keys.dart';
import 'settings/settings_store.dart';

/// The app database. Tests override this with an in-memory database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.open();
  ref.onDispose(db.close);
  return db;
});

final settingsStoreProvider = Provider<SettingsStore>(
  (ref) => SettingsStore(ref.watch(appDatabaseProvider).settingsDao),
);

/// The native engine on Android; the fake elsewhere (tests, other platforms).
final backgroundEngineProvider = Provider<BackgroundEngine>((ref) {
  if (Platform.isAndroid) {
    final engine = AndroidBackgroundEngine();
    ref.onDispose(engine.dispose);
    return engine;
  }
  return FakeBackgroundEngine();
});

/// App language: null follows the system, otherwise "en" or "ar".
final localeProvider = StreamProvider<Locale?>((ref) {
  return ref.watch(settingsStoreProvider).watch<String>(SettingsKeys.language).map(
        (code) => switch (code) {
          'en' || 'ar' => Locale(code!),
          _ => null,
        },
      );
});

final themeModeProvider = StreamProvider<ThemeMode>((ref) {
  return ref.watch(settingsStoreProvider).watch<String>(SettingsKeys.theme).map(
        (name) => ThemeMode.values.asNameMap()[name] ?? ThemeMode.system,
      );
});

/// Persists the language choice (null = system).
Future<void> setLanguage(WidgetRef ref, String? code) {
  final store = ref.read(settingsStoreProvider);
  return code == null ? store.remove(SettingsKeys.language) : store.write(SettingsKeys.language, code);
}

Future<void> setThemeMode(WidgetRef ref, ThemeMode mode) =>
    ref.read(settingsStoreProvider).write(SettingsKeys.theme, mode.name);
