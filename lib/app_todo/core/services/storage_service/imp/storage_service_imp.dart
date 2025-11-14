import 'dart:convert';

import 'package:infornert_teste/app_todo/core/services/storage_service/i_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageServiceSharedPrefs implements IStorageService {
  @override
  Future<void> write<T>(String key, T value) async {
    final prefs = await SharedPreferences.getInstance();

    if (value is String) {
      await prefs.setString(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is List<String>) {
      await prefs.setStringList(key, value);
    } else {
      final jsonStr = jsonEncode(value);
      await prefs.setString(key, jsonStr);
    }
  }

  @override
  Future<T?> read<T>(
    String key, {
    T Function(Map<String, dynamic>)? fromMap,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final stored = prefs.get(key);

    if (stored == null) return null;

    if (stored is String) {
      try {
        final decoded = jsonDecode(stored);

        if (decoded is Map<String, dynamic> && fromMap != null) {
          return fromMap(decoded);
        }

        if (T == String) return stored as T;
      } catch (_) {
        return stored as T;
      }
    }

    if (stored is int && T == int) return stored as T;
    if (stored is double && T == double) return stored as T;
    if (stored is bool && T == bool) return stored as T;
    if (stored is List<String> && T == List<String>) return stored as T;

    return null;
  }

  @override
  Future<void> removeKey(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }

  @override
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
