import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/interface/persync_cached_interface.dart';
import 'package:persistent_sync/persistent_sync.dart';

abstract interface class PersyncListRepository<T>
    implements PersyncCachedInterface<T> {
  Future<List<T>?>? getItems({dynamic filter});
  int get perPage;
}

abstract class PersyncListRepositoryImpl<T>
    implements PersyncListRepository<T> {
  final PersistentSync persync;
  PersyncListRepositoryImpl(this.persync);

  @override
  int get perPage => 0;

  @override
  List<T> get cached => getEntityList(persync.cached)!;

  @override
  set cached(List<T> value) {
    persync.cached = getDtoList(value);
  }

  @override
  Future<void> resetCached(List<T> items) async =>
      persync.resetCached(getDtoList(items));

  @override
  Future<void> addToCached(List<T> items) =>
      persync.addToCached(getDtoList(items));

  @override
  Future<List<T>?>? getItems({dynamic filter}) async {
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
