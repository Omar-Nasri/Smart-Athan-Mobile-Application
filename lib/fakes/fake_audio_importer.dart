import '../core/models/audio_import.dart';
import '../features/athan_sounds/domain/audio_importer.dart';

/// Returns the queued results for the next pick; empty means "user cancelled".
class FakeAudioImporter implements AudioImporter {
  final List<List<ImportResult>> queued = [];
  final List<ImportTarget> requestedTargets = [];

  @override
  Future<List<ImportResult>> pickAndImport(ImportTarget target) async {
    requestedTargets.add(target);
    return queued.isEmpty ? const [] : queued.removeAt(0);
  }
}
