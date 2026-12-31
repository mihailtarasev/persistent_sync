import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/extension/list_extension.dart';
import 'package:persistent_sync/interface/persync_cached_interface.dart';
import 'package:persistent_sync/interface/persync_interface.dart';
import 'package:persistent_sync/interface/persync_validator_interface.dart';

class PersistentSync<T extends PersyncDto>
    implements PersyncInterface<T>, PersyncCachedInterface<T> {
  final PersyncValidatorInterface? _validator;
  final PersyncInterface<T>? _localRepository;
  final PersyncInterface<T>? _cachedRemoteRepository;
  late PersyncInterface<T>? _currentRepository;
  @override
  List<T> cached = [];

  PersistentSync(
    this._localRepository,
    this._cachedRemoteRepository, {
    this._validator,
  }) {
    _currentRepository = _localRepository;
  }

  Future<List<T>?> restore(bool isRemoteCache, {dynamic filter}) async {
    updateRepositoryType(isRemoteCache);
    final items = await getItems(filter: filter);
    if (items != null) await resetCached(items);
    return Future.value(items);
  }

  @override
  Future<T?> createItem(T item) async {
    await _validator?.createItem(item);
    final result = await _currentRepository?.createItem(item);
    if (result != null) cached.upsertBegin([result], (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> createItems(List<T> items) async {
    await _validator?.createItems(items);
    final result = await _currentRepository?.createItems(items);
    if (result != null) cached.upsertBegin(result, (e) => e.id);
    return result;
  }

  @override
  Future<T?> getItem({dynamic filter}) async {
    await _validator?.getItem(filter: filter);
    final result = await _currentRepository?.getItem(filter: filter);
    if (result != null) cached.upsertBegin([result], (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?>? getItems({dynamic filter}) async {
    await _validator?.getItems(filter: filter);
    final result = await _currentRepository?.getItems(filter: filter);
    if (result != null) {
      cached.upsertBegin(result, (e) => e.id, toBegin: false);
    }
    return result;
  }

  @override
  Future<T?> upsertItem(T item) async {
    await _validator?.upsertItem(item);
    final result = await _currentRepository?.upsertItem(item);
    if (result != null) {
      cached.upsertBegin([result], (e) => e.id);
    }
    return result;
  }

  @override
  Future<List<T>?> upsertItems(List<T> items) async {
    await _validator?.upsertItems(items);
    final result = await _currentRepository?.upsertItems(items);
    if (result != null) cached.upsertBegin(result, (e) => e.id);
    return result;
  }

  @override
  Future<List<T>?> deleteItems({dynamic filter}) async {
    await _validator?.deleteItems(filter: filter);
    final items = await _currentRepository?.deleteItems(filter: filter);
    if (items != null) cached.removeBy(items, (it) => it.id);
    return items;
  }

  @override
  Future<List<T>?> deleteCache({dynamic filter}) async {
    await _validator?.deleteCache(filter: filter);
    final items = await _currentRepository?.deleteCache(filter: filter);
    if (items != null) cached.removeBy(items, (it) => it.id);
    return items;
  }

  @override
  Future<void> resetCached(List<T> items) async {
    cached = items;
  }

  @override
  Future<void> addToCached(List<T> items) async {
    cached.addAll(items);
  }

  @override
  void updateRepositoryType(bool isRemoteCache) {
    cached = [];
    _currentRepository = isRemoteCache
        ? _cachedRemoteRepository
        : _localRepository;
  }
}
