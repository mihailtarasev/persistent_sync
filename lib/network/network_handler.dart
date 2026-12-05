abstract class PersyncNetworkHandler<T> {
  Future<T?> handleCreateItemRequest(T item) => Future.value();

  Future<List<T>?> handleCreateItemsRequest(List<T> items) => Future.value();

  Future<T?> handleGetItemRequest({dynamic filter}) => Future.value();

  Future<List<T>?> handleGetItemsRequest({dynamic filter}) => Future.value();

  Future<T?> handleUpsertItemRequest(T item) => Future.value();

  Future<List<T>?> handleUpsertItemsRequest(List<T> items) => Future.value();

  Future<List<T>?> handleDeleteItemsRequest({dynamic filter}) => Future.value();
}
