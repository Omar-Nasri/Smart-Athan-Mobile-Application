import 'dart:convert';

import '../database/app_database.dart';

/// Typed JSON access to the `settings` table.
///
/// Missing or corrupt values read as null so callers apply their defaults;
/// a bad value can never crash the app.
class SettingsStore {
  SettingsStore(this._dao);

  final SettingsDao _dao;

  Future<T?> read<T>(String key) async => _decode<T>(await _dao.read(key));

  Stream<T?> watch<T>(String key) => _dao.watch(key).map(_decode<T>);

  Future<void> write(String key, Object? value) => _dao.write(key, jsonEncode(value));

  Future<void> remove(String key) => _dao.remove(key);

  static T? _decode<T>(String? raw) {
    if (raw == null) return null;
    try {
      final value = jsonDecode(raw);
      return value is T ? value : null;
    } on FormatException {
      return null;
    }
  }
}
