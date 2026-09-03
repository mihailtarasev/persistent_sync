abstract class PersyncDao<T> {
  Future<T?> getItem({dynamic filter});

  Future<List<T>> getItems({int? page, int? perPage, dynamic filter});

  Future<T> upsertItem(T item);

  Future<List<T>?> upsertItems(List<T> items);

  Future<List<T>> deleteItems({dynamic filter});
}
