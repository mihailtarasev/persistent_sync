import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/data/list_entity.dart';
import 'package:persistent_sync/persistent_sync.dart';

abstract interface class PersyncListRepository<T>
    implements PersistentSyncCachedInterface<T> {
  Future<List<T>?>? getItems({PersyncFilterDto? filter});
}

abstract class PersyncListRepositoryImpl<T extends PersyncListEntity>
    implements PersyncListRepository<T> {
  final PersistentSync persync;
  PersyncListRepositoryImpl(this.persync);

  @override
  int get perPage => persync.perPage;

  @override
  int get page => persync.page;

  @override
  List<T> get cached => getEntityList(persync.cached)!;

  @override
  set cached(List<T> value) {
    persync.cached = getDtoList(value);
  }

  @override
  Future<bool> resetCache(List<T> items) async =>
      persync.resetCache(getDtoList(items));

  @override
  Future<bool> setCache(List<T> items) => persync.setCache(getDtoList(items));

  @override
  Future<List<T>?>? getItems({PersyncFilterDto? filter}) async {
    final items = await persync.getItems(filter: filter);
    return getEntityList(items);
  }

  @override
  void updateRepositoryType(bool isRemoteCache) =>
      persync.updateRepositoryType(isRemoteCache);

  List<PersyncDto> getDtoList(List<T> items);

  List<T>? getEntityList(List<PersyncDto>? items);

  T? getEntity(PersyncDto? item);
}
