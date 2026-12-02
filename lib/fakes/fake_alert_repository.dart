import 'dart:async';

import '../core/models/custom_alert.dart';
import '../features/alerts/domain/alert_repository.dart';

class FakeAlertRepository implements AlertRepository {
  final _alerts = <int, CustomAlert>{};
  final _changed = StreamController<void>.broadcast();
  var _nextId = 1;

  List<CustomAlert> _snapshot() => List.unmodifiable(_alerts.values);

  @override
  Stream<List<CustomAlert>> watchAll() async* {
    yield _snapshot();
    yield* _changed.stream.map((_) => _snapshot());
  }

  @override
  Future<int> upsert(CustomAlert alert) async {
    final id = alert.id == 0 ? _nextId++ : alert.id;
    _alerts[id] = alert.copyWith(id: id);
    _changed.add(null);
    return id;
  }

  @override
  Future<void> delete(int id) async {
    _alerts.remove(id);
    _changed.add(null);
  }

  @override
  Future<void> setEnabled(int id, bool enabled) async {
    final a = _alerts[id];
    if (a == null) return;
    _alerts[id] = a.copyWith(enabled: enabled);
    _changed.add(null);
  }
}
