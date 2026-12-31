import 'package:persistent_sync/exception/persync_except.dart';
import 'package:persistent_sync/interface/persync_interface.dart';
import 'package:persistent_sync/network/network_handler.dart';

class PersyncRemoteRepository<T> implements PersyncInterface<T> {
  final PersyncNetworkHandler<T> network;

  PersyncRemoteRepository(this.network);

  @override
  Future<T?> createItem(T item) => network.handleCreateItemRequest(item);

  @override
  Future<List<T>?> createItems(List<T> items) =>
      network.handleCreateItemsRequest(items);

  @override
  Future<T?> getItem({dynamic filter}) async =>
      await network.handleGetItemRequest(filter: filter);

  @override
  Future<List<T>?> getItems({dynamic filter}) =>
      network.handleGetItemsRequest(filter: filter);

  @override
  Future<T?> upsertItem(T item) => network.handleUpsertItemRequest(item);

  @override
  Future<List<T>?> upsertItems(List<T> items) =>
      network.handleUpsertItemsRequest(items);

  @override
  Future<dynamic> deleteItems({dynamic filter}) =>
      network.handleDeleteItemsRequest();

  @override
  Future<List<T>?> deleteCache({dynamic filter}) =>
      throw PersyncExcept(toString());
}
