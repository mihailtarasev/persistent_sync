import 'package:persistent_sync/data/dto.dart';

abstract class PersyncNetworkHandler<T extends PersyncDto> {
  const PersyncNetworkHandler();

  Future<T?> handleGetItemRequest();

  Future<List<T>?> handleGetItemsRequest({int? page, int? perPage});

  Future<T?> handleSetItemRequest(T item);

  Future<List<T>?> handleSetItemsRequest(List<T> items);

  Future<List<T>?> handleDeleteItemsRequest();
}
