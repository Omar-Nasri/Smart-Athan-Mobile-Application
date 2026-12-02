import 'package:flutter_test/flutter_test.dart';
import 'package:smart_athan/core/models/models.dart';

void main() {
  group('WeekDays', () {
    test('stores DateTime weekdays as bits, Monday = bit 0', () {
      final days = WeekDays.of([DateTime.monday, DateTime.friday]);
      expect(days.mask, 0x01 | 0x10);
      expect(days.contains(DateTime.monday), isTrue);
      expect(days.contains(DateTime.friday), isTrue);
      expect(days.contains(DateTime.saturday), isFalse);
    });

    test('lists selected days Saturday first (FR-D4)', () {
      final days = WeekDays.of([DateTime.friday, DateTime.saturday, DateTime.monday]);
      expect(days.days, [DateTime.saturday, DateTime.monday, DateTime.friday]);
      expect(WeekDays.displayOrder.first, DateTime.saturday);
      expect(WeekDays.displayOrder.last, DateTime.friday);
    });

    test('all, none and toggle', () {
      expect(WeekDays.all.isAll, isTrue);
      expect(WeekDays.all.days, hasLength(7));
      expect(WeekDays.none.isEmpty, isTrue);
      expect(WeekDays.none.toggle(DateTime.sunday).days, [DateTime.sunday]);
      expect(WeekDays.all.toggle(DateTime.sunday).contains(DateTime.sunday), isFalse);
    });

    test('rejects invalid weekdays', () {
      expect(() => WeekDays.of([0]), throwsRangeError);
      expect(() => WeekDays.of([8]), throwsRangeError);
    });
  });

  group('Prayer', () {
    test('engine codes match the Pigeon contract', () {
      expect(Prayer.values.map((p) => p.engineCode), ['FAJR', 'DHUHR', 'ASR', 'MAGHRIB', 'ISHA']);
      expect(Prayer.fromEngineCode('ASR'), Prayer.asr);
      expect(() => Prayer.fromEngineCode('SUNRISE'), throwsArgumentError);
    });
  });

  group('CustomAlert', () {
    test('offset is negative before and positive after the Athan', () {
      const sound = SoundRef(id: 1, displayName: 'a', filePath: '/x/a.mp3', sizeBytes: 1);
      const alert = CustomAlert(
        id: 0,
        name: 'Prepare',
        prayer: Prayer.fajr,
        direction: OffsetDirection.before,
        minutes: 15,
        days: WeekDays.all,
        sound: sound,
        enabled: true,
      );
      expect(alert.offset, const Duration(minutes: -15));
      expect(alert.copyWith(direction: OffsetDirection.after).offset, const Duration(minutes: 15));
    });
  });

  group('AppLocation', () {
    test('JSON round trip and cache key', () {
      const loc = AppLocation(
        latitude: 21.4225,
        longitude: 39.8262,
        name: 'Makkah',
        timeZoneId: 'Asia/Riyadh',
        source: LocationSource.city,
      );
      expect(AppLocation.fromJson(loc.toJson()), loc);
      expect(loc.cacheKey, '21.42,39.83@Asia/Riyadh');
    });
  });

  group('PrayerDay', () {
    test('requires all five prayers', () {
      final t = DateTime.utc(2026, 12, 3, 2);
      expect(
        () => PrayerDay(date: DateTime(2026, 12, 3), times: {Prayer.fajr: t}, sunrise: t),
        throwsArgumentError,
      );
    });
  });
}
