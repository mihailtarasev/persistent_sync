import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/network/network_handler.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncRemoteRepository<T extends PersyncDto>
    extends PersistentSyncInterface<T> {
  final PersyncNetworkHandler<T> _network;

  const PersyncRemoteRepository(this._network);

  @override
  dynamic get persyncStatus => _network.persyncStatus;

  @override
  Future<T?> createItem(T item) => _network.handleCreateItemRequest(item);

  @override
  Future<List<T>?> createItems(List<T> items) =>
      _network.handleCreateItemsRequest(items);

  @override
  Future<T?> getItem({dynamic filter}) async =>
      await _network.handleGetItemRequest();

  @override
  Future<List<T>?> getItems({PersyncFilterDto? filter}) =>
      _network.handleGetItemsRequest(filter: filter);

  @override
  Future<T?> upsertItem(T item) => _network.handleUpsertItemRequest(item);

  @override
  Future<List<T>?> upsertItems(List<T> items) =>
      _network.handleUpsertItemsRequest(items);

  @override
  Future<List<T>?> deleteItems({dynamic filter}) =>
      _network.handleDeleteItemsRequest();

  @override
  Future<bool> setCache(List<T> items) => Future.value(true);

  @override
  Future<bool> resetCache(List<T> items) => Future.value(true);
}
