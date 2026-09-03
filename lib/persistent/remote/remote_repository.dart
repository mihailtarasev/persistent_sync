import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/network/network_handler.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncRemoteRepository<T extends PersyncDto>
    extends PersistentSyncInterface<T> {
  final PersyncNetworkHandler<T> network;

  const PersyncRemoteRepository(this.network);

  @override
  Future<T?> getItem({dynamic filter}) async =>
      await network.handleGetItemRequest();

  @override
  Future<List<T>?> getItems({int? page, int? perPage, dynamic filter}) =>
      network.handleGetItemsRequest(page: page, perPage: perPage);

  @override
  Future<T?> upsertItem(T item) => network.handleSetItemRequest(item);

  @override
  Future<List<T>?> upsertItems(List<T> items) =>
      network.handleSetItemsRequest(items);

  @override
  Future<List<T>?> deleteItems({dynamic filter}) =>
      network.handleDeleteItemsRequest();

  @override
  Future<bool> setCache(List<T> items) => Future.value(true);

  @override
  Future<bool> resetCache(List<T> items) => Future.value(true);
}
