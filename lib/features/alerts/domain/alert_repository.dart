import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/custom_alert.dart';
import '../../../fakes/fake_alert_repository.dart';

/// Custom alerts (T5-01, M2). Every write ends with ScheduleSync.sync().
abstract interface class AlertRepository {
  Stream<List<CustomAlert>> watchAll();

  /// Inserts when `alert.id == 0`, otherwise updates. Returns the id.
  Future<int> upsert(CustomAlert alert);
  Future<void> delete(int id);
  Future<void> setEnabled(int id, bool enabled);
}

final alertRepositoryProvider = Provider<AlertRepository>((ref) => FakeAlertRepository());
