/// Keys of the `settings` table (ARCHITECTURE §5). Values are JSON.
///
/// Owners: T1 defines the keys; T5 owns the Settings UI; T2 writes `location`.
abstract final class SettingsKeys {
  static const athanEnabled = 'athan_enabled';
  static const athanEnabledPerPrayer = 'athan_enabled_per_prayer';
  static const location = 'location';

  /// Always "umm_al_qura" (read-only, FR-C1).
  static const method = 'method';
  static const ramadanIshaAdjust = 'ramadan_isha_adjust';
  static const audioStream = 'audio_stream';
  static const volume = 'volume';
  static const fadeInSeconds = 'fade_in_s';
  static const maxPlaySeconds = 'max_play_s';
  static const vibrate = 'vibrate';
  static const language = 'language';
  static const theme = 'theme';
  static const onboardingDone = 'onboarding_done';

  static const all = [
    athanEnabled,
    athanEnabledPerPrayer,
    location,
    method,
    ramadanIshaAdjust,
    audioStream,
    volume,
    fadeInSeconds,
    maxPlaySeconds,
    vibrate,
    language,
    theme,
    onboardingDone,
  ];
}
