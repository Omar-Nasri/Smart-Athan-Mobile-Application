import 'dart:async';

import '../core/models/prayer.dart';
import '../core/models/sound_ref.dart';
import '../features/athan_sounds/domain/athan_sound_repository.dart';

class FakeAthanSoundRepository implements AthanSoundRepository {
  FakeAthanSoundRepository([Map<Prayer, List<SoundRef>> initial = const {}]) {
    for (final p in Prayer.values) {
      _folders[p] = [...?initial[p]];
    }
  }

  final _folders = <Prayer, List<SoundRef>>{};
  final _changed = StreamController<void>.broadcast();

  /// Test helper: adds a sound to a folder.
  void add(Prayer prayer, SoundRef sound) {
    _folders[prayer]!.add(sound);
    _changed.add(null);
  }

  @override
  Stream<List<SoundRef>> watch(Prayer prayer) async* {
    yield List.unmodifiable(_folders[prayer]!);
    yield* _changed.stream.map((_) => List.unmodifiable(_folders[prayer]!));
  }

  @override
  Stream<Map<Prayer, int>> watchCounts() async* {
    Map<Prayer, int> counts() => {for (final p in Prayer.values) p: _folders[p]!.length};
    yield counts();
    yield* _changed.stream.map((_) => counts());
  }

  @override
  Future<void> delete(int id) async {
    for (final list in _folders.values) {
      list.removeWhere((s) => s.id == id);
    }
    _changed.add(null);
  }
}
