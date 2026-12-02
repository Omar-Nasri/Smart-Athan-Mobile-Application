/// Values shared with the Kotlin engine through the Pigeon contract.
/// Mirrored in android/.../engine/EngineConstants.kt; both sides are tested
/// against pigeons/engine_constants.json.
abstract final class EngineConstants {
  /// Bump together with Kotlin whenever pigeons/engine_api.dart changes.
  static const int contractVersion = 1;

  static const kinds = {kindAthan, kindAlert, kindEmptyFolderNotice};
  static const kindAthan = 'ATHAN';
  static const kindAlert = 'ALERT';
  static const kindEmptyFolderNotice = 'EMPTY_FOLDER_NOTICE';

  static const prayers = {'FAJR', 'DHUHR', 'ASR', 'MAGHRIB', 'ISHA'};

  static const outcomes = {
    'played',
    'stopped_by_user',
    'empty',
    'file_missing',
    'skipped_late',
    'interrupted',
    'failed',
  };

  static const permissionGranted = 'granted';
  static const permissionDenied = 'denied';
  static const permissionNotRequired = 'not_required';
  static const permissionUnknown = 'unknown';
  static const permissionStates = {
    permissionGranted,
    permissionDenied,
    permissionNotRequired,
    permissionUnknown,
  };

  static const streamAlarm = 'alarm';
  static const streamMedia = 'media';
  static const streams = {streamAlarm, streamMedia};

  /// Length of the plan sent to the engine (ARCHITECTURE §6.1).
  static const Duration planHorizon = Duration(days: 30);
}
