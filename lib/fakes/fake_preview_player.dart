import 'dart:async';

import '../core/models/preview_state.dart';
import '../core/models/sound_ref.dart';
import '../features/athan_sounds/domain/preview_player.dart';

/// Tracks play/stop state without producing audio.
class FakePreviewPlayer implements PreviewPlayer {
  PreviewState _state = PreviewState.idle;
  final _states = StreamController<PreviewState>.broadcast();

  PreviewState get current => _state;

  @override
  Stream<PreviewState> get state async* {
    yield _state;
    yield* _states.stream;
  }

  @override
  Future<void> play(SoundRef sound) async {
    _emit(PreviewState(
      soundId: sound.id,
      isPlaying: true,
      duration: sound.durationMs == null ? null : Duration(milliseconds: sound.durationMs!),
    ));
  }

  @override
  Future<void> stop() async => _emit(PreviewState.idle);

  void _emit(PreviewState s) {
    _state = s;
    _states.add(s);
  }
}
