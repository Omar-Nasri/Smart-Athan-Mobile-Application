import '../core/models/prayer_day.dart';
import '../features/prayer_times/domain/prayer_times_repository.dart';

/// Returns only the days it was seeded with; it never computes times.
class FakePrayerTimesRepository implements PrayerTimesRepository {
  FakePrayerTimesRepository([Iterable<PrayerDay> days = const []]) {
    for (final d in days) {
      _days[_key(d.date)] = d;
    }
  }

  final _days = <String, PrayerDay>{};

  static String _key(DateTime d) => '${d.year}-${d.month}-${d.day}';

  @override
  Stream<PrayerDay?> watchDay(DateTime date) => Stream.value(_days[_key(date)]);

  @override
  Future<List<PrayerDay>> range(DateTime from, int days) async => [
        for (var i = 0; i < days; i++)
          ?_days[_key(DateTime(from.year, from.month, from.day + i))],
      ];
}
