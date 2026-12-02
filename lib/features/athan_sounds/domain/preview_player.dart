import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/preview_state.dart';
import '../../../core/models/sound_ref.dart';
import '../../../fakes/fake_preview_player.dart';

/// In-app preview (just_audio), one sound at a time (T3-04). Not used for
/// scheduled playback, which is native (D-07).
abstract interface class PreviewPlayer {
  Stream<PreviewState> get state;
  Future<void> play(SoundRef sound);
  Future<void> stop();
}

final previewPlayerProvider = Provider<PreviewPlayer>((ref) => FakePreviewPlayer());
