import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/persistent/local/dao.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncLocalRepository<T extends PersyncDto>
    extends PersistentSyncInterface<T> {
  final PersyncDao<T> dao;
  PersyncLocalRepository(this.dao);

  @override
  Future<T?> getItem({dynamic filter}) => dao.getItem(filter: filter);

  @override
  Future<List<T>?> getItems({int? page, int? perPage, dynamic filter}) =>
      dao.getItems(page: page, perPage: perPage, filter: filter);

  @override
  Future<T> upsertItem(T item) => dao.upsertItem(item);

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
