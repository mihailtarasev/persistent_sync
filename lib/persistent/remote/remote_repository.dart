import 'package:flutter/material.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/network/network_handler.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncRemoteRepository<T> implements PersistentSyncInterface<T> {
  @protected
  final PersyncNetworkHandler<T> network;

  PersyncRemoteRepository(this.network);

  @override
  dynamic get persyncStatus => network.persyncStatus;

  @override
  Future<T?> createItem(T item) => network.handleCreateItemRequest(item);

  @override
  Future<List<T>?> createItems(List<T> items) =>
      network.handleCreateItemsRequest(items);

  @override
  Future<T?> getItem({dynamic filter}) async =>
      await network.handleGetItemRequest();

  @override
  Future<List<T>?> getItems({PersyncFilterDto? filter}) =>
      network.handleGetItemsRequest(filter: filter);

  @override
  Future<T?> upsertItem(T item) => network.handleUpsertItemRequest(item);

  @override
  Future<List<T>?> upsertItems(List<T> items) =>
      network.handleUpsertItemsRequest(items);

  @override
  Future<dynamic> deleteItems({dynamic filter}) =>
      network.handleDeleteItemsRequest();
}
