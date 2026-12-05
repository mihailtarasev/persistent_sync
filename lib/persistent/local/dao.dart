mixin PersyncDao<T> {
  dynamic persyncStatus;

  Future<T?> createItem(T item) => Future.value();

  Future<List<T>?> createItems(List<T> items) => Future.value();

  Future<T?> getItem({dynamic filter}) => Future.value();

  Future<List<T>?> getItems({dynamic filter}) => Future.value();

  Future<T?> upsertItem(T item) => Future.value();

  Future<List<T>?> upsertItems(List<T> items) => Future.value();

  Future<List<T>?> deleteItems({dynamic filter}) => Future.value();
}
