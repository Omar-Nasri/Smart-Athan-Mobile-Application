import 'prayer.dart';
import 'sound_ref.dart';

/// Where imported files go: one Athan folder, or the shared alert-sound library.
sealed class ImportTarget {
  const ImportTarget();
}

class AthanFolderTarget extends ImportTarget {
  const AthanFolderTarget(this.prayer);
  final Prayer prayer;
}

class AlertLibraryTarget extends ImportTarget {
  const AlertLibraryTarget();
}

/// Why a picked file was not imported.
enum ImportFailure { duplicate, unreadable, unsupportedFormat, noSpace, other }

/// Result for one picked file.
class ImportResult {
  const ImportResult.success(SoundRef this.sound, {required this.sourceName})
      : failure = null;
  const ImportResult.failed(ImportFailure this.failure, {required this.sourceName})
      : sound = null;

  final String sourceName;
  final SoundRef? sound;
  final ImportFailure? failure;

  bool get isSuccess => sound != null;
}
