import 'dart:convert';

import 'package:infornert_teste/app_todo/core/services/storage_service/i_storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StorageServiceSharedPrefs implements IStorageService {
  @override
  Future<void> write<T>(String key, T value) async {
    final prefs = await SharedPreferences.getInstance();

    if (value is String) {
      await prefs.setString(key, value);
      return;
    }
    if (value is int) {
      await prefs.setInt(key, value);
      return;
    }
    if (value is double) {
      await prefs.setDouble(key, value);
      return;
    }
    if (value is bool) {
      await prefs.setBool(key, value);
      return;
    }
    if (value is List<String>) {
      await prefs.setStringList(key, value);
      return;
    }

    final jsonStr = jsonEncode(value);
    await prefs.setString(key, jsonStr);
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

        return stored as T;
      } catch (_) {
        return stored as T;
      }
    }

    return stored as T?;
  }

  @override
  Future<void> writeList<T>(
    String key,
    List<T> list, {
    required Map<String, dynamic> Function(T item) toMap,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = list.map((item) => toMap(item)).toList();

    final jsonString = jsonEncode(jsonList);
    await prefs.setString(key, jsonString);
  }

  @override
  Future<List<T>> readList<T>(
    String key, {
    required T Function(Map<String, dynamic>) fromMap,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getString(key);

    if (stored == null) return [];

    final decoded = jsonDecode(stored);

    return (decoded as List)
        .map((item) => fromMap(item as Map<String, dynamic>))
        .toList();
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
