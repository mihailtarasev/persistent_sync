import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/data/repository.dart';
import 'package:persistent_sync/persistent/local/cached_remote_repository.dart';
import 'package:persistent_sync/persistent/local/local_repository.dart';
import 'package:tar_lib/component/extension/list_extension.dart';

/// КЕШИРОВАНИЕ ЛОКАЛЬНЫЙ И ВНЕШНИЙ РЕПОЗИТОРИЙ
/// Локальный репозиторий кеширует Инкогнито и Пользователя Внешнего репозитория (ПВР)
/// Инкогнито для userId == 0, иначе ПВР
/// Алгоритм кеширования:
/// Для Инкогнито, _cached берет из Drift
/// Для ПВЗ:
/// _cached берет из Drift, если есть данные,
/// иначе запрашивает данные с (Внешнего Репозитория) и пишет в Drift
/// LogOut стирает данные ПВР из Drift, для синхронизации кеш и ПВР
///
abstract class PersistentSyncInterface<T> {
  const PersistentSyncInterface();
  Future<T?> createItem(T item);
  Future<List<T>?> createItems(List<T> items);
  Future<T?> getItem({dynamic filter});
  Future<List<T>?>? getItems({PersyncFilterDto? filter});
  Future<T?> upsertItem(T item);
  Future<List<T>?> upsertItems(List<T> items);
  Future<List<T>?> deleteItems({dynamic filter});
  Future<bool> setCache(List<T> items);
  Future<bool> resetCache(List<T> items);
  dynamic get persyncStatus;
}

abstract class PersistentSync<T extends PersyncDto>
    extends PersistentSyncInterface<T> {
  List<T> cached = [];
  final PersyncLocalRepository<T> localRepository;
  final PersyncCachedRemoteRepository<T> cachedRemoteRepository;
  PersistentSyncInterface<T>? currentRepository;
  int get page => 0;
  int get perPage => 10;
  List<T> get items => cached;
  @override
  dynamic get persyncStatus => currentRepository?.persyncStatus;

  PersistentSync(this.localRepository, this.cachedRemoteRepository);

  Future<List<T>?> restore(PersyncRepository repository) async {
    updateRepositoryType(repository);
    final items = await getItems(
      filter: PersyncFilterDto(page: page, perPage: perPage),
    );
    resetCache(items);
    return Future.value(items);
  }

  @override
  Future<T?> createItem(T item) async {
    final result = await currentRepository?.createItem(item);
    if (result != null) cached.upsertBegin([result], (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> createItems(List<T> items) async {
    final result = await currentRepository?.createItems(items);
    if (result != null) cached.upsertBegin(result, (e) => e.id);
    return result;
  }

  @override
  Future<T?> getItem({dynamic filter}) async {
    return await currentRepository?.getItem(filter: filter);
  }

  @override
  Future<List<T>?>? getItems({PersyncFilterDto? filter}) =>
      currentRepository?.getItems(filter: filter);

  @override
  Future<T?> upsertItem(T item) async {
    final result = await currentRepository?.upsertItem(item);
    if (result != null) cached.upsertBegin([result], (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> upsertItems(List<T> items) async {
    final result = await currentRepository?.upsertItems(items);
    if (result != null) cached.upsertBegin(result, (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> deleteItems({dynamic filter}) async {
    final items = await currentRepository?.deleteItems(filter: filter);
    if (items != null) cached.removeBy(items, (it) => it.id);
    return items;
  }

  @override
  Future<bool> resetCache(List<T>? items) async {
    if (items == null) return false;
    cached = items;
    return true;
  }

  @override
  Future<bool> setCache(List<T>? items) async {
    if (items == null) return false;
    cached.addAll(items);
    return true;
  }

  void updateRepositoryType(PersyncRepository repository) {
    cached = [];
    currentRepository = null;
    if (repository.isIncognito) {
      currentRepository = localRepository;
    } else if (repository.isRemoteCache) {
      currentRepository = cachedRemoteRepository;
    }
  }
}
