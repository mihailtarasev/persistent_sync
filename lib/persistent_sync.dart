import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/extension/list_extension.dart';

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
abstract interface class PersistentSyncInterface<T> {
  PersistentSyncInterface();
  Future<T?> createItem(T item);
  Future<List<T>?> createItems(List<T> items);
  Future<T?> getItem({dynamic filter});
  Future<List<T>?>? getItems({PersyncFilterDto? filter});
  Future<T?> upsertItem(T item);
  Future<List<T>?> upsertItems(List<T> items);
  Future<dynamic> deleteItems({dynamic filter});
  dynamic get persyncStatus;
}

abstract interface class PersistentSyncCachedInterface<T> {
  List<T> cached = [];
  int get page;
  int get perPage;
  Future<bool> addToCached(List<T> items);
  Future<bool> resetCached(List<T> items);
  void updateRepositoryType(bool isRemoteCache);
}

class PersistentSync<T extends PersyncDto>
    implements PersistentSyncInterface<T>, PersistentSyncCachedInterface<T> {
  final PersistentSyncInterface<T> _localRepository;
  final PersistentSyncInterface<T> _cachedRemoteRepository;
  late PersistentSyncInterface<T> _currentRepository;
  @override
  List<T> cached = [];
  @override
  final int page;
  @override
  final int perPage;
  @override
  dynamic get persyncStatus => _currentRepository.persyncStatus;

  PersistentSync(
    this._localRepository,
    this._cachedRemoteRepository, {
    this.page = 0,
    this.perPage = 10,
  }) {
    _currentRepository = _localRepository;
  }

  Future<List<T>?> restore(bool isRemoteCache) async {
    updateRepositoryType(isRemoteCache);
    final items = await getItems(
      filter: PersyncFilterDto(page: page, perPage: perPage),
    );
    resetCached(items);
    return Future.value(items);
  }

  @override
  Future<T?> createItem(T item) async {
    final result = await _currentRepository.createItem(item);
    if (result != null) cached.upsertBegin([result], (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> createItems(List<T> items) async {
    final result = await _currentRepository.createItems(items);
    if (result != null) cached.upsertBegin(result, (e) => e.id);
    return result;
  }

  @override
  Future<T?> getItem({dynamic filter}) async {
    final result = await _currentRepository.getItem(filter: filter);
    if (result != null) cached.upsertBegin([result], (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?>? getItems({PersyncFilterDto? filter}) async {
    final result = await _currentRepository.getItems(filter: filter);
    if (result != null) cached.upsertBegin(result, (e) => e.id);
    return result;
  }

  @override
  Future<T?> upsertItem(T item) async {
    final result = await _currentRepository.upsertItem(item);
    if (result != null) cached.upsertBegin([result], (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> upsertItems(List<T> items) async {
    final result = await _currentRepository.upsertItems(items);
    if (result != null) cached.upsertBegin(result, (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> deleteItems({dynamic filter}) async {
    final items = await _currentRepository.deleteItems(filter: filter);
    if (items != null) cached.removeBy(items, (it) => it.id);
    return items;
  }

  @override
  Future<bool> resetCached(List<T>? items) async {
    if (items == null) return false;
    cached = items;
    return true;
  }

  @override
  Future<bool> addToCached(List<T>? items) async {
    if (items == null) return false;
    cached.addAll(items);
    return true;
  }

  @override
  void updateRepositoryType(bool isRemoteCache) {
    cached = [];
    _currentRepository = isRemoteCache
        ? _cachedRemoteRepository
        : _localRepository;
  }
}
