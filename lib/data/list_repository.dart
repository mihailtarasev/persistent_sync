import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/data/list_dto.dart';
import 'package:persistent_sync/persistent_sync.dart';

abstract interface class PersyncListRepository<T extends PersyncListDto> {
  final PersistentSync<T> repository;
  const PersyncListRepository(this.repository);
  // Получить список на текущий момент
  Future<List<T>> getListRows();

  int get perPage;

  dynamic get filter => null;

  // Запросить новые элементы списка
  Future<(bool, List<T>?)> getResponse(int page);

  // Добавить новые элементы в текущий список
  Future<void> insertListRows(List<T>? listCards);

  // Обновить кеш
  Future<bool> resetCache();
}

class PersyncListRepositoryImpl<T extends PersyncListDto>
    implements PersyncListRepository<T> {
  @override
  final PersistentSync<T> repository;
  const PersyncListRepositoryImpl(this.repository);

  @override
  int get perPage => repository.perPage;

  @override
  Future<bool> resetCache() async {
    return repository.resetCache(repository.cached.take(perPage).toList());
  }

  @override
  Future<List<T>> getListRows() async {
    return repository.items;
  }

  @override
  Future<(bool, List<T>?)> getResponse(int page) async {
    final filter = PersyncFilterDto(page: page, perPage: perPage);
    final items = await repository.getItems(filter: filter);
    final success = items != null;
    return Future.value((success, items));
  }

  @override
  Future<void> insertListRows(List<T>? listCards) async {
    await repository.setCache(listCards);
  }

  @override
  get filter => true;
}
