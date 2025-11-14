abstract class IStorageService {
  Future<void> write<T>(String key, T value);
  Future<T?> read<T>(String key, {T Function(Map<String, dynamic>)? fromMap});

  Future<void> removeKey(String key);
  Future<void> clearAll();
}
