import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/prayer.dart';
import '../../../core/models/sound_ref.dart';
import '../../../fakes/fake_athan_sound_repository.dart';

/// The five Athan folders (T3-02).
abstract interface class AthanSoundRepository {
  Stream<List<SoundRef>> watch(Prayer prayer);
  Stream<Map<Prayer, int>> watchCounts();

  /// Removes the row and the private copy, then triggers a schedule sync.
  Future<void> delete(int id);
}

final athanSoundRepositoryProvider = Provider<AthanSoundRepository>(
  (ref) => FakeAthanSoundRepository(),
);
