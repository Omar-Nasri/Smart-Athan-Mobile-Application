import 'package:material_ui/material_ui.dart' show SizedBox;
import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_athan/app.dart';
import 'package:smart_athan/core/database/app_database.dart';
import 'package:smart_athan/core/providers.dart';
import 'package:smart_athan/fakes/fake_background_engine.dart';

/// In-memory database for widget tests.
AppDatabase newTestDatabase() =>
    AppDatabase(DatabaseConnection(NativeDatabase.memory(), closeStreamsSynchronously: true));

/// Pumps the real app on an in-memory database and the fake engine.
Future<AppDatabase> pumpApp(WidgetTester tester, {AppDatabase? db}) async {
  final database = db ?? newTestDatabase();
  addTearDown(() async {
    // Unmount first so drift stream subscriptions are cancelled.
    await tester.pumpWidget(const SizedBox());
    await database.close();
  });
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        backgroundEngineProvider.overrideWithValue(FakeBackgroundEngine()),
      ],
      child: const SmartAthanApp(),
    ),
  );
  await settle(tester);
  return database;
}

/// Lets drift queries (real async I/O) complete, then settles animations.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 5; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 20)));
    await tester.pump();
  }
  await tester.pumpAndSettle();
}
