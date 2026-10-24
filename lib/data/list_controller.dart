import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/data/list_entity.dart';
import 'package:persistent_sync/data/list_repository.dart';

abstract interface class PersyncListController<T extends PersyncListEntity> {
  final PersyncListRepository<T> repository;
  const PersyncListController(this.repository);
  // Получить список на текущий момент
  Future<List<T>> getListRows();

  int get perPage;

  dynamic get filter => null;

  // Запросить новые элементы списка
  Future<(bool, List<T>?)> getResponse(int page);

  // Добавить новые элементы в текущий список
  Future<void> insertListRows(List<T> listCards);

  // Обновить кеш
  Future<bool> resetCache();
}

class PersyncListControllerImpl<T extends PersyncListEntity>
    implements PersyncListController<T> {
  @override
  final PersyncListRepository<T> repository;
  const PersyncListControllerImpl(this.repository);

  @override
  int get perPage => repository.perPage;

  @override
  Future<bool> resetCache() async {
    return repository.resetCache(repository.cached.take(perPage).toList());
  }

  @override
  Future<List<T>> getListRows() async => repository.cached;

  @override
  Future<(bool, List<T>?)> getResponse(int page) async {
    final filter = PersyncFilterDto(page: page, perPage: perPage);
    final items = await repository.getItems(filter: filter);
    final success = items != null;
    return Future.value((success, items));
  }

  @override
  Future<void> insertListRows(List<T> listCards) async {
    await repository.setCache(listCards);
  }

  @override
  get filter => true;
}
