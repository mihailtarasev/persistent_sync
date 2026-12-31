abstract interface class PersyncValidatorInterface<T> {
  PersyncValidatorInterface();
  Future<void> createItem(T item);
  Future<void> createItems(List<T> items);
  Future<void> getItem({dynamic filter});
  Future<void> getItems({dynamic filter});
  Future<void> upsertItem(T item);
  Future<void> upsertItems(List<T> items);
  Future<void> deleteItems({dynamic filter});
  Future<void> deleteCache({dynamic filter});
}
