import 'package:flutter/material.dart';
import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/persistent/local/dao.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncLocalRepository<T extends PersyncDto>
    implements PersistentSyncInterface<T> {
  @protected
  final PersyncDao<T> dao;
  PersyncLocalRepository(this.dao);

  @override
  dynamic get persyncStatus => dao.persyncStatus;

  @override
  Future<T?> createItem(T item) => dao.createItem(item);

  @override
  Future<List<T>?> createItems(List<T> items) => dao.createItems(items);

  @override
  Future<T?> getItem({dynamic filter}) => dao.getItem(filter: filter);

  @override
  Future<List<T>?> getItems({PersyncFilterDto? filter}) =>
      dao.getItems(filter: filter);

  @override
  Future<T?> upsertItem(T item) => dao.upsertItem(item);

  @override
  Future<List<T>?> upsertItems(List<T> items) => dao.upsertItems(items);

  @override
  Future<List<T>?> deleteItems({dynamic filter}) =>
      dao.deleteItems(filter: filter);

  @override
  Future<bool> setCache(List<T> items) async {
    await dao.upsertItems(items);
    return true;
  }

  @override
  Future<bool> resetCache(List<T> items) => Future.value(true);
}
