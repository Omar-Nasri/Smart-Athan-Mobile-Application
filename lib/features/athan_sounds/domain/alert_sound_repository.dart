import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/sound_ref.dart';
import '../../../fakes/fake_alert_sound_repository.dart';

/// Shared library of alert sounds (T3-03, M2).
abstract interface class AlertSoundRepository {
  Stream<List<SoundRef>> watchAll();

  /// Returns false when an alert still uses the sound (nothing is deleted).
  Future<bool> delete(int id);
}

final alertSoundRepositoryProvider = Provider<AlertSoundRepository>(
  (ref) => FakeAlertSoundRepository(),
);
