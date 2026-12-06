abstract interface class PersyncCachedInterface<T> {
  List<T> cached = [];
  Future<void> addToCached(List<T> items);
  Future<void> resetCached(List<T> items);
  void updateRepositoryType(bool isRemoteCache);
}
