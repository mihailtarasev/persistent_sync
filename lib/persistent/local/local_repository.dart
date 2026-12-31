import 'package:persistent_sync/interface/persync_interface.dart';
import 'package:persistent_sync/persistent/local/dao.dart';

class PersyncLocalRepository<T> implements PersyncInterface<T> {
  final PersyncDao<T> dao;
  PersyncLocalRepository(this.dao);

  @override
  Future<T?> createItem(T item) => dao.createItem(item);

  @override
  Future<List<T>?> createItems(List<T> items) => dao.createItems(items);

  @override
  Future<T?> getItem({dynamic filter}) => dao.getItem(filter: filter);

  @override
  Future<List<T>?> getItems({dynamic filter}) => dao.getItems(filter: filter);

  @override
  Future<T?> upsertItem(T item) => dao.upsertItem(item);

  @override
  Future<List<T>?> upsertItems(List<T> items) => dao.upsertItems(items);

  @override
  Future<List<T>?> deleteItems({dynamic filter}) =>
      dao.deleteItems(filter: filter);

  @override
  Future<List<T>?> deleteCache({dynamic filter}) =>
      dao.deleteCache(filter: filter);
}
