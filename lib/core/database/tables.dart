// The drift DSL references a column inside its own getter for CHECK
// constraints; the generator parses these getters, they are never called.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import '../models/offset_direction.dart';
import '../models/prayer.dart';

// Schema from docs/ARCHITECTURE.md §5 (Flutter database).
// Any change after T1 needs a schemaVersion bump and a migration, coordinated
// by PM (INTEGRATION_GUIDE §1).

/// Imported Athan recordings, one row per file per prayer folder.
@DataClassName('AthanSoundRow')
class AthanSounds extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get prayer => textEnum<Prayer>()();
  TextColumn get displayName => text().withLength(min: 1, max: 255)();

  /// Absolute path of the private copy inside app storage.
  TextColumn get filePath => text().unique()();
  IntColumn get durationMs => integer().nullable()();
  IntColumn get sizeBytes => integer()();

  /// SHA-256 of the file bytes; used to reject duplicates in a folder.
  TextColumn get contentHash => text()();
  DateTimeColumn get importedAt => dateTime()();

  @override
  List<Set<Column>> get uniqueKeys => [
        {prayer, contentHash},
      ];
}

/// Shared alert-sound library; one file can be used by many alerts.
@DataClassName('AlertSoundRow')
class AlertSounds extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get displayName => text().withLength(min: 1, max: 255)();
  TextColumn get filePath => text().unique()();
  IntColumn get durationMs => integer().nullable()();
  IntColumn get sizeBytes => integer()();
  TextColumn get contentHash => text().unique()();
  DateTimeColumn get importedAt => dateTime()();
}

@DataClassName('CustomAlertRow')
class CustomAlerts extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get prayer => textEnum<Prayer>()();
  TextColumn get direction => textEnum<OffsetDirection>()();
  IntColumn get offsetMinutes =>
      integer().check(offsetMinutes.isBetweenValues(0, 180))();

  /// Bit (weekday - 1) per selected day, Monday = bit 0. At least one day.
  IntColumn get daysMask => integer().check(daysMask.isBetweenValues(1, 127))();

  /// A sound in use cannot be deleted (FK RESTRICT; T3-03 shows a message).
  IntColumn get soundId =>
      integer().references(AlertSounds, #id, onDelete: KeyAction.restrict)();
  BoolColumn get enabled => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Cached prayer times. All instants are UTC epoch milliseconds.
@DataClassName('PrayerDayRow')
class PrayerDays extends Table {
  /// Local calendar date at the location, "yyyy-MM-dd".
  TextColumn get date => text().withLength(min: 10, max: 10)();

  /// [AppLocation.cacheKey].
  TextColumn get locationKey => text()();
  IntColumn get fajr => integer()();
  IntColumn get sunrise => integer()();
  IntColumn get dhuhr => integer()();
  IntColumn get asr => integer()();
  IntColumn get maghrib => integer()();
  IntColumn get isha => integer()();

  /// "local" (computed with Umm Al-Qura on the device) or "aladhan".
  TextColumn get source => text()();
  IntColumn get computedAt => integer()();

  @override
  Set<Column> get primaryKey => {date, locationKey};
}

/// Key/value settings; values are JSON. Keys are listed in SettingsKeys.
@DataClassName('SettingRow')
class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column> get primaryKey => {key};
}
