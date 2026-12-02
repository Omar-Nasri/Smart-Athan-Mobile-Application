import 'dart:async';

import '../core/models/app_location.dart';
import '../features/prayer_times/domain/location_repository.dart';

/// In-memory location. [refreshFromGps] fails unless a GPS fix was seeded.
class FakeLocationRepository implements LocationRepository {
  FakeLocationRepository({AppLocation? initial, this.gpsFix}) : _current = initial;

  AppLocation? gpsFix;
  AppLocation? _current;
  final _changes = StreamController<AppLocation?>.broadcast();

  @override
  Stream<AppLocation?> watch() async* {
    yield _current;
    yield* _changes.stream;
  }

  @override
  Future<AppLocation> refreshFromGps() async {
    final fix = gpsFix;
    if (fix == null) throw StateError('FakeLocationRepository: no GPS fix seeded');
    await setManual(fix);
    return fix;
  }

  @override
  Future<void> setManual(AppLocation location) async {
    _current = location;
    _changes.add(location);
  }
}
