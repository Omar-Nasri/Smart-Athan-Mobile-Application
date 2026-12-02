import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:drift/native.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_athan/core/database/app_database.dart';
import 'package:smart_athan/core/models/offset_direction.dart';
import 'package:smart_athan/core/models/prayer.dart';
import 'package:smart_athan/core/settings/settings_store.dart';

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  final now = DateTime.utc(2026, 12, 2, 12);

  AthanSoundsCompanion athan(Prayer p, String name, String hash) => AthanSoundsCompanion.insert(
        prayer: p,
        displayName: name,
        filePath: '/data/audio/athan/${p.name}/$hash.mp3',
        sizeBytes: 1000,
        contentHash: hash,
        importedAt: now,
        durationMs: const Value(180000),
      );

  Future<int> alertSound(String hash) => db.alertSoundsDao.insertSound(AlertSoundsCompanion.insert(
        displayName: 'Chime $hash',
        filePath: '/data/audio/alerts/$hash.mp3',
        sizeBytes: 500,
        contentHash: hash,
        importedAt: now,
      ));

  CustomAlertsCompanion alert(int soundId, {int minutes = 15, int days = 0x7F}) =>
      CustomAlertsCompanion.insert(
        name: 'Prepare for prayer',
        prayer: Prayer.fajr,
        direction: OffsetDirection.before,
        offsetMinutes: minutes,
        daysMask: days,
        soundId: soundId,
        createdAt: now,
        updatedAt: now,
      );

  test('schema matches the Dart table definitions', () async {
    await db.validateDatabaseSchema();
  });

  test('foreign keys are enforced', () async {
    final row = await db.customSelect('PRAGMA foreign_keys').getSingle();
    expect(row.data.values.single, 1);
  });

  group('AthanSoundsDao', () {
    test('lists per prayer and counts every folder', () async {
      await db.athanSoundsDao.insertSound(athan(Prayer.fajr, 'Makkah', 'h1'));
      await db.athanSoundsDao.insertSound(athan(Prayer.fajr, 'Madinah', 'h2'));
      await db.athanSoundsDao.insertSound(athan(Prayer.isha, 'Makkah', 'h1'));

      final fajr = await db.athanSoundsDao.byPrayer(Prayer.fajr);
      expect(fajr.map((r) => r.displayName), ['Makkah', 'Madinah']);
      expect(fajr.first.durationMs, 180000);

      final counts = await db.athanSoundsDao.watchCounts().first;
      expect(counts, {
        Prayer.fajr: 2,
        Prayer.dhuhr: 0,
        Prayer.asr: 0,
        Prayer.maghrib: 0,
        Prayer.isha: 1,
      });
    });

    test('rejects the same file twice in one folder', () async {
      await db.athanSoundsDao.insertSound(athan(Prayer.fajr, 'Makkah', 'h1'));
      final dup = athan(Prayer.fajr, 'Copy', 'h1').copyWith(filePath: const Value('/other.mp3'));
      expect(() => db.athanSoundsDao.insertSound(dup), throwsA(isA<SqliteException>()));
    });

    test('delete removes the row', () async {
      final id = await db.athanSoundsDao.insertSound(athan(Prayer.asr, 'A', 'h1'));
      expect(await db.athanSoundsDao.deleteById(id), 1);
      expect(await db.athanSoundsDao.byId(id), isNull);
    });
  });

  group('AlertSoundsDao and CustomAlertsDao', () {
    test('alert joins its sound and can be toggled', () async {
      final soundId = await alertSound('s1');
      final id = await db.customAlertsDao.insertAlert(alert(soundId));
      await db.customAlertsDao.setEnabled(id, false, now);

      final rows = await db.customAlertsDao.watchAllWithSound().first;
      expect(rows, hasLength(1));
      expect(rows.single.alert.enabled, isFalse);
      expect(rows.single.alert.direction, OffsetDirection.before);
      expect(rows.single.sound.displayName, 'Chime s1');
    });

    test('a sound used by an alert cannot be deleted', () async {
      final soundId = await alertSound('s1');
      final alertId = await db.customAlertsDao.insertAlert(alert(soundId));

      expect(await db.alertSoundsDao.isInUse(soundId), isTrue);
      expect(await db.alertSoundsDao.deleteIfUnused(soundId), isFalse);
      expect(await db.alertSoundsDao.byId(soundId), isNotNull);

      await db.customAlertsDao.deleteById(alertId);
      expect(await db.alertSoundsDao.deleteIfUnused(soundId), isTrue);
      expect(await db.alertSoundsDao.byId(soundId), isNull);
    });

    test('one sound can be reused by several alerts (FR-D6)', () async {
      final soundId = await alertSound('s1');
      await db.customAlertsDao.insertAlert(alert(soundId));
      await db.customAlertsDao.insertAlert(alert(soundId, minutes: 30));
      expect(await db.customAlertsDao.watchAllWithSound().first, hasLength(2));
    });

    test('CHECK constraints reject out-of-range minutes and empty days', () async {
      final soundId = await alertSound('s1');
      expect(() => db.customAlertsDao.insertAlert(alert(soundId, minutes: 181)),
          throwsA(isA<SqliteException>()));
      expect(() => db.customAlertsDao.insertAlert(alert(soundId, days: 0)),
          throwsA(isA<SqliteException>()));
    });

    test('an alert cannot point to a missing sound', () async {
      expect(() => db.customAlertsDao.insertAlert(alert(999)), throwsA(isA<SqliteException>()));
    });
  });

  group('PrayerDaysDao', () {
    PrayerDaysCompanion day(String date, {String key = 'k', int base = 0}) =>
        PrayerDaysCompanion.insert(
          date: date,
          locationKey: key,
          fajr: base + 1,
          sunrise: base + 2,
          dhuhr: base + 3,
          asr: base + 4,
          maghrib: base + 5,
          isha: base + 6,
          source: 'local',
          computedAt: 0,
        );

    test('upsert replaces a day and range is ordered and filtered', () async {
      await db.prayerDaysDao.upsertAll([day('2026-12-03'), day('2026-12-02'), day('2026-12-02', key: 'other')]);
      await db.prayerDaysDao.upsertAll([day('2026-12-02', base: 100)]);

      final rows = await db.prayerDaysDao.range('k', '2026-12-01', '2026-12-31');
      expect(rows.map((r) => r.date), ['2026-12-02', '2026-12-03']);
      expect(rows.first.fajr, 101);

      expect(await db.prayerDaysDao.deleteBefore('2026-12-03'), 2);
    });
  });

  group('SettingsStore', () {
    test('JSON values round trip; corrupt values read as null', () async {
      final store = SettingsStore(db.settingsDao);
      await store.write('language', 'ar');
      await store.write('athan_enabled', true);
      await store.write('athan_enabled_per_prayer', {'fajr': true, 'asr': false});

      expect(await store.read<String>('language'), 'ar');
      expect(await store.read<bool>('athan_enabled'), isTrue);
      expect(await store.read<Map<String, dynamic>>('athan_enabled_per_prayer'), {'fajr': true, 'asr': false});
      expect(await store.read<int>('language'), isNull, reason: 'wrong type');

      await db.settingsDao.write('broken', '{not json');
      expect(await store.read<String>('broken'), isNull);

      await store.remove('language');
      expect(await store.read<String>('language'), isNull);
    });
  });
}
