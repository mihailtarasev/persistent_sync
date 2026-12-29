import 'package:persistent_sync/exception/persync_except.dart';

abstract class PersyncNetworkHandler<T> {
  Future<T?> handleCreateItemRequest(T item) => throw PersyncExcept(toString());

  Future<List<T>?> handleCreateItemsRequest(List<T> items) =>
      throw PersyncExcept(toString());

  Future<T?> handleGetItemRequest({dynamic filter}) =>
      throw PersyncExcept(toString());

  Future<List<T>?> handleGetItemsRequest({dynamic filter}) =>
      throw PersyncExcept(toString());

  Future<T?> handleUpsertItemRequest(T item) => throw PersyncExcept(toString());

  Future<List<T>?> handleUpsertItemsRequest(List<T> items) =>
      throw PersyncExcept(toString());

  Future<List<T>?> handleDeleteItemsRequest({dynamic filter}) =>
      throw PersyncExcept(toString());
}
