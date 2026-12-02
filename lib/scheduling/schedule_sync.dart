import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../fakes/fake_schedule_sync.dart';

/// The ONLY way to change the native schedule (ARCHITECTURE §2 rule 5).
///
/// T5-05 implements it: plan with EventPlanner, call
/// BackgroundEngine.replacePlan, and treat the sync as successful only when
/// `PlanResult.accepted == true`.
abstract interface class ScheduleSync {
  /// [reason] is logged, e.g. "app_open", "alert_saved", "sound_deleted".
  Future<void> sync(String reason);
}

final scheduleSyncProvider = Provider<ScheduleSync>((ref) => FakeScheduleSync());
