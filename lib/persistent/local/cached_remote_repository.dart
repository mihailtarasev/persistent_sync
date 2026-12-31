import 'package:persistent_sync/interface/persync_interface.dart';
import 'package:persistent_sync/persistent/local/local_repository.dart';
import 'package:persistent_sync/persistent/remote/remote_repository.dart';

class PersyncCachedRemoteRepository<T> implements PersyncInterface<T> {
  final PersyncRemoteRepository<T> remoteRepository;
  final PersyncLocalRepository<T> remoteCacheRepository;

  PersyncCachedRemoteRepository(
    this.remoteRepository,
    this.remoteCacheRepository,
  );

  @override
  Future<T?> createItem(T item) async {
    final remote = await remoteRepository.createItem(item);
    if (remote != null) await remoteCacheRepository.createItem(remote);
    return remote;
  }

  @override
  Future<List<T>?> createItems(List<T> items) async {
    final remote = await remoteRepository.createItems(items);
    if (remote != null) await remoteCacheRepository.createItems(remote);
    return remote;
  }

  @override
  Future<T?> getItem({dynamic filter}) async {
    final remoteCache = await remoteCacheRepository.getItem(filter: filter);
    if (remoteCache != null) return remoteCache;
    final remote = await remoteRepository.getItem(filter: filter);
    if (remote != null) await remoteCacheRepository.upsertItem(remote);
    return remote;
  }

  @override
  Future<List<T>?> getItems({dynamic filter}) async {
    final remoteCache = await remoteCacheRepository.getItems(filter: filter);
    if (remoteCache != null && remoteCache.isNotEmpty) return remoteCache;
    final remote = await remoteRepository.getItems(filter: filter);
    if (remote != null && remote.isNotEmpty) {
      await remoteCacheRepository.upsertItems(remote);
    }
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
  Future<List<T>?> deleteCache({dynamic filter}) async {
    return await remoteCacheRepository.deleteItems(filter: filter);
  }
}
