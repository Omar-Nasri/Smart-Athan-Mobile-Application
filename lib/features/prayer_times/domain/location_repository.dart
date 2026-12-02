import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/models/app_location.dart';
import '../../../fakes/fake_location_repository.dart';

/// Current location (GPS or manual). Implemented by T2-02.
abstract interface class LocationRepository {
  Stream<AppLocation?> watch();
  Future<AppLocation> refreshFromGps();
  Future<void> setManual(AppLocation location);
}

/// T2 replaces the fake with the real repository.
final locationRepositoryProvider = Provider<LocationRepository>(
  (ref) => FakeLocationRepository(),
);
