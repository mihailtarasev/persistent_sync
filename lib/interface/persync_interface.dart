abstract interface class PersyncInterface<T> {
  PersyncInterface();
  Future<T?> createItem(T item);
  Future<List<T>?> createItems(List<T> items);
  Future<T?> getItem({dynamic filter});
  Future<List<T>?>? getItems({dynamic filter});
  Future<T?> upsertItem(T item);
  Future<List<T>?> upsertItems(List<T> items);
  Future<dynamic> deleteItems({dynamic filter});
  Future<List<T>?> deleteCache({dynamic filter});
}
