import 'package:flutter/material.dart';
import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/network/network_handler.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncRemoteRepository<T extends PersyncDto>
    extends PersistentSyncInterface<T> {
  @protected
  final PersyncNetworkHandler<T> network;

  const PersyncRemoteRepository(this.network);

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

  @override
  Future<bool> setCache(List<T> items) => Future.value(true);

  @override
  Future<bool> resetCache(List<T> items) => Future.value(true);
}
