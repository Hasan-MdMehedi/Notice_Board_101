import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Remembers which notices the user read (or marked unread) on this device.
///
/// The mock server forgets everything when the app restarts, so these saved
/// flags are applied on top of the server data. Stored as JSON:
/// `{"n_001": true, "n_002": false}`.
class ReadStateLocalDataSource {
  ReadStateLocalDataSource(this._prefs);

  static const _key = 'notice_read_state';

  final SharedPreferences _prefs;

  Map<String, bool> readFlags() {
    final raw = _prefs.getString(_key);
    if (raw == null) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((id, value) => MapEntry(id, value == true));
    } on FormatException {
      return {}; // Broken data should never crash the app.
    }
  }

  Future<void> saveReadFlags(Map<String, bool> changes) async {
    final merged = {...readFlags(), ...changes};
    await _prefs.setString(_key, jsonEncode(merged));
  }
}
