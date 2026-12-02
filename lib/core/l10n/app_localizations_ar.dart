// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'الأذان الذكي';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navAthan => 'الأذان';

  @override
  String get navAlerts => 'التنبيهات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get daySaturday => 'السبت';

  @override
  String get daySunday => 'الأحد';

  @override
  String get dayMonday => 'الاثنين';

  @override
  String get dayTuesday => 'الثلاثاء';

  @override
  String get dayWednesday => 'الأربعاء';

  @override
  String get dayThursday => 'الخميس';

  @override
  String get dayFriday => 'الجمعة';

  @override
  String get homeTitle => 'مواقيت الصلاة';

  @override
  String get homeComingSoon =>
      'ستظهر هنا مواقيت الصلاة لليوم حسب تقويم أم القرى، والصلاة القادمة مع العد التنازلي.';

  @override
  String get athanTitle => 'أصوات الأذان';

  @override
  String get athanComingSoon =>
      'ستظهر هنا مجلدات الصلوات الخمس: الفجر، الظهر، العصر، المغرب، العشاء.';

  @override
  String get alertsTitle => 'التنبيهات المخصصة';

  @override
  String get alertsComingSoon => 'ستظهر هنا التذكيرات قبل الأذان أو بعده.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get languageSystem => 'لغة النظام';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get themeSystem => 'حسب النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get settingsMethod => 'طريقة الحساب';

  @override
  String get methodUmmAlQura => 'أم القرى (مكة المكرمة)';

  @override
  String get inDevelopment => 'قيد التطوير';

  @override
  String plannedFor(String task) {
    return 'مخطط في $task';
  }

  @override
  String get diagnosticsTitle => 'المحرك الأصلي';

  @override
  String get diagnosticsConnected => 'متصل';

  @override
  String get diagnosticsFailed => 'غير متصل';

  @override
  String get diagnosticsChecking => 'جارٍ الفحص…';

  @override
  String diagnosticsContract(int version) {
    return 'إصدار العقد $version';
  }

  @override
  String diagnosticsDevice(String manufacturer, String model, int sdk) {
    return '$manufacturer $model، أندرويد API $sdk';
  }

  @override
  String get diagnosticsEcho => 'اختبار الرسائل في الاتجاهين';

  @override
  String diagnosticsEchoOk(int ms) {
    return 'ردّ Kotlin خلال $ms ملّي ثانية';
  }

  @override
  String get diagnosticsRetry => 'اختبر مجددًا';

  @override
  String get diagnosticsScheduling => 'محرك الجدولة';

  @override
  String get diagnosticsSchedulingPending =>
      'لم يُبنَ بعد (T4). لا يوجد أذان مجدول.';
}
