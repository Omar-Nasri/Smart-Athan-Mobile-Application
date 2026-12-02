import 'prayer.dart';

/// Prayer times of one local calendar day at one location.
class PrayerDay {
  PrayerDay({
    required this.date,
    required Map<Prayer, DateTime> times,
    required this.sunrise,
  }) : times = Map.unmodifiable(times) {
    if (!Prayer.values.every(times.containsKey)) {
      throw ArgumentError.value(times, 'times', 'Must contain all five prayers');
    }
  }

  /// Local calendar date (year, month, day only).
  final DateTime date;

  /// All five prayers, as UTC instants.
  final Map<Prayer, DateTime> times;

  /// UTC instant.
  final DateTime sunrise;

  DateTime timeOf(Prayer p) => times[p]!;
}
