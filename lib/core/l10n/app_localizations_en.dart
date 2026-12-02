// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Smart Athan';

  @override
  String get navHome => 'Home';

  @override
  String get navAthan => 'Athan';

  @override
  String get navAlerts => 'Alerts';

  @override
  String get navSettings => 'Settings';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get daySaturday => 'Saturday';

  @override
  String get daySunday => 'Sunday';

  @override
  String get dayMonday => 'Monday';

  @override
  String get dayTuesday => 'Tuesday';

  @override
  String get dayWednesday => 'Wednesday';

  @override
  String get dayThursday => 'Thursday';

  @override
  String get dayFriday => 'Friday';

  @override
  String get homeTitle => 'Prayer times';

  @override
  String get homeComingSoon =>
      'Today\'s Umm Al-Qura prayer times, the next prayer and its countdown will appear here.';

  @override
  String get athanTitle => 'Athan sounds';

  @override
  String get athanComingSoon =>
      'Your five prayer folders (Fajr, Dhuhr, Asr, Maghrib, Isha) will appear here.';

  @override
  String get alertsTitle => 'Custom alerts';

  @override
  String get alertsComingSoon =>
      'Reminders before or after each Athan will appear here.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsMethod => 'Calculation method';

  @override
  String get methodUmmAlQura => 'Umm Al-Qura (Makkah)';

  @override
  String get inDevelopment => 'In development';

  @override
  String plannedFor(String task) {
    return 'Planned for $task';
  }

  @override
  String get diagnosticsTitle => 'Native engine';

  @override
  String get diagnosticsConnected => 'Connected';

  @override
  String get diagnosticsFailed => 'Not connected';

  @override
  String get diagnosticsChecking => 'Checking…';

  @override
  String diagnosticsContract(int version) {
    return 'Contract version $version';
  }

  @override
  String diagnosticsDevice(String manufacturer, String model, int sdk) {
    return '$manufacturer $model, Android API $sdk';
  }

  @override
  String get diagnosticsEcho => 'Two-way message test';

  @override
  String diagnosticsEchoOk(int ms) {
    return 'Kotlin replied in $ms ms';
  }

  @override
  String get diagnosticsRetry => 'Test again';

  @override
  String get diagnosticsScheduling => 'Scheduling engine';

  @override
  String get diagnosticsSchedulingPending =>
      'Not built yet (T4). No Athan is scheduled.';
}
