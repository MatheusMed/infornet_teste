abstract class IStorageService {
  Future<void> write<T>(String key, T value);
  Future<T?> read<T>(String key, {T Function(Map<String, dynamic>)? fromMap});

  Future<void> writeList<T>(
    String key,
    List<T> list, {
    required Map<String, dynamic> Function(T item) toMap,
  });
  Future<List<T>> readList<T>(
    String key, {
    required T Function(Map<String, dynamic>) fromMap,
  });

  Future<void> removeKey(String key);
  Future<void> clearAll();
}
