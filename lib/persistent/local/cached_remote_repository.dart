import 'package:persistent_sync/data/dto.dart';
import 'package:persistent_sync/persistent/local/local_repository.dart';
import 'package:persistent_sync/persistent/remote/remote_repository.dart';
import 'package:persistent_sync/persistent_sync.dart';

class PersyncCachedRemoteRepository<T extends PersyncDto>
    extends PersistentSyncInterface<T> {
  final PersyncRemoteRepository<T> remoteRepository;
  final PersyncLocalRepository<T> remoteCacheRepository;

  const PersyncCachedRemoteRepository(
    this.remoteRepository,
    this.remoteCacheRepository,
  );

  @override
  Future<T?> getItem({dynamic filter}) async {
    final remoteCache = await remoteCacheRepository.getItem(filter: filter);
    if (remoteCache != null) return remoteCache;
    final remote = await remoteRepository.getItem(filter: filter);
    if (remote == null) return null;
    await setCache([remote]);
    return remote;
  }

  @override
  Future<List<T>?> getItems({int? page, int? perPage, dynamic filter}) async {
    final remoteCache = await remoteCacheRepository.getItems(
      page: page,
      perPage: perPage,
      filter: filter,
    );
    if (remoteCache != null) return remoteCache;
    final remote = await remoteRepository.getItems(
      page: page,
      perPage: perPage,
      filter: filter,
    );
    if (remote == null) return null;
    await setCache(remote);
    return remote;
  }

  @override
  Future<T?> upsertItem(T item) async {
    final remote = await remoteRepository.upsertItem(item);
    if (remote != null) await remoteCacheRepository.upsertItem(remote);
    return remote;
  }

  @override
  Future<List<T>?> upsertItems(List<T> items) async {
    final remote = await remoteRepository.upsertItems(items);
    if (remote != null) await remoteCacheRepository.upsertItems(remote);
    return remote;
  }

  @override
  Future<List<T>?> deleteItems({dynamic filter}) async {
    final remote = await remoteRepository.deleteItems(filter: filter);
    if (remote != null) await remoteCacheRepository.deleteItems(filter: filter);
    return remote;
  }

  @override
  Future<bool> setCache(List<T> items) async {
    return await remoteCacheRepository.setCache(items);
  }

  @override
  Future<bool> resetCache(List<T> items) {
    return Future.value(true);
  }
}
