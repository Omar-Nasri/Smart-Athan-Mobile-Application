import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/prayer_day.dart';
import '../../../fakes/fake_prayer_times_repository.dart';

/// Umm Al-Qura prayer times for the current location. Implemented by T2-01/T2-03.
abstract interface class PrayerTimesRepository {
  /// [date] is a local calendar date at the current location.
  Stream<PrayerDay?> watchDay(DateTime date);

  /// [days] consecutive days starting at [from] (used by the planner, 30 days).
  Future<List<PrayerDay>> range(DateTime from, int days);
}

final prayerTimesRepositoryProvider = Provider<PrayerTimesRepository>(
  (ref) => FakePrayerTimesRepository(),
);
