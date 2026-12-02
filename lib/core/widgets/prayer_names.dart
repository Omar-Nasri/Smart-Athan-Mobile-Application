import '../l10n/app_localizations.dart';
import '../models/prayer.dart';

/// Localised prayer and weekday names.
extension PrayerNames on AppLocalizations {
  String prayerName(Prayer p) => switch (p) {
        Prayer.fajr => prayerFajr,
        Prayer.dhuhr => prayerDhuhr,
        Prayer.asr => prayerAsr,
        Prayer.maghrib => prayerMaghrib,
        Prayer.isha => prayerIsha,
      };

  /// [weekday] uses DateTime numbering (monday = 1 … sunday = 7).
  String weekdayName(int weekday) => switch (weekday) {
        DateTime.monday => dayMonday,
        DateTime.tuesday => dayTuesday,
        DateTime.wednesday => dayWednesday,
        DateTime.thursday => dayThursday,
        DateTime.friday => dayFriday,
        DateTime.saturday => daySaturday,
        DateTime.sunday => daySunday,
        _ => throw ArgumentError.value(weekday, 'weekday'),
      };
}
