import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/persistent/local/dao.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncLocalRepository<T extends PersyncDto>
    extends PersistentSyncInterface<T> {
  final PersyncDao<T> _dao;
  PersyncLocalRepository(this._dao);

  @override
  dynamic get persyncStatus => _dao.persyncStatus;

  @override
  Future<T?> createItem(T item) => _dao.createItem(item);

  @override
  Future<List<T>?> createItems(List<T> items) => _dao.createItems(items);

  @override
  Future<T?> getItem({dynamic filter}) => _dao.getItem(filter: filter);

  @override
  Future<List<T>?> getItems({PersyncFilterDto? filter}) =>
      _dao.getItems(filter: filter);

  @override
  Future<T?> upsertItem(T item) => _dao.upsertItem(item);

  @override
  Future<List<T>?> upsertItems(List<T> items) => _dao.upsertItems(items);

  @override
  Future<List<T>?> deleteItems({dynamic filter}) =>
      _dao.deleteItems(filter: filter);

  @override
  Future<bool> setCache(List<T> items) async {
    await _dao.upsertItems(items);
    return true;
  }

  @override
  Future<bool> resetCache(List<T> items) => Future.value(true);
}
