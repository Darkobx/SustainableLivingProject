import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Thin wrapper around shared_preferences for JSON list storage.
class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static Future<StorageService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return StorageService(prefs);
  }

  List<Map<String, dynamic>> readList(String key) {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded.cast<Map<String, dynamic>>();
    } catch (_) {
      return [];
    }
  }

  Future<void> writeList(String key, List<Map<String, dynamic>> value) {
    return _prefs.setString(key, jsonEncode(value));
  }

  List<String> readStringList(String key) => _prefs.getStringList(key) ?? [];

  Future<void> writeStringList(String key, List<String> value) =>
      _prefs.setStringList(key, value);
}
