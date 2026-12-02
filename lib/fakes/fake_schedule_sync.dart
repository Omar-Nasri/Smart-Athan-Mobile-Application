import '../scheduling/schedule_sync.dart';

/// Records sync reasons; sends nothing to the engine.
class FakeScheduleSync implements ScheduleSync {
  final List<String> reasons = [];

  @override
  Future<void> sync(String reason) async => reasons.add(reason);
}
