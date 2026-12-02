import 'dart:async';

import '../core/models/sound_ref.dart';
import '../features/athan_sounds/domain/alert_sound_repository.dart';

class FakeAlertSoundRepository implements AlertSoundRepository {
  FakeAlertSoundRepository([List<SoundRef> initial = const []]) : _sounds = [...initial];

  final List<SoundRef> _sounds;

  /// Ids that an alert uses; delete() refuses them, like the real repository.
  final Set<int> inUse = {};
  final _changed = StreamController<void>.broadcast();

  void add(SoundRef sound) {
    _sounds.add(sound);
    _changed.add(null);
  }

  @override
  Stream<List<SoundRef>> watchAll() async* {
    yield List.unmodifiable(_sounds);
    yield* _changed.stream.map((_) => List.unmodifiable(_sounds));
  }

  @override
  Future<bool> delete(int id) async {
    if (inUse.contains(id)) return false;
    _sounds.removeWhere((s) => s.id == id);
    _changed.add(null);
    return true;
  }
}
