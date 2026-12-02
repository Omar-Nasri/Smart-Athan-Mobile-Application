import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/audio_import.dart';
import '../../../fakes/fake_audio_importer.dart';

/// Picks audio with the system picker and stores a private copy (FR-A7, T3-01).
abstract interface class AudioImporter {
  Future<List<ImportResult>> pickAndImport(ImportTarget target);
}

final audioImporterProvider = Provider<AudioImporter>((ref) => FakeAudioImporter());
