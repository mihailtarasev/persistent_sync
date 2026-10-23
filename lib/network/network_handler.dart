import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';

abstract class PersyncNetworkHandler<T extends PersyncDto> {
  dynamic persyncStatus;

  Future<T?> handleCreateItemRequest(T item) => Future.value();

  Future<List<T>?> handleCreateItemsRequest(List<T> items) => Future.value();

  Future<T?> handleGetItemRequest({PersyncFilterDto? filter}) => Future.value();

  Future<List<T>?> handleGetItemsRequest({PersyncFilterDto? filter}) =>
      Future.value();

  Future<T?> handleUpsertItemRequest(T? item) => Future.value();

  Future<List<T>?> handleUpsertItemsRequest(List<T> items) => Future.value();

  Future<List<T>?> handleDeleteItemsRequest({PersyncFilterDto? filter}) =>
      Future.value();
}
