import 'package:persistent_sync/data/filter_dto.dart';
import 'package:persistent_sync/data/list_dto.dart';
import 'package:persistent_sync/persistent_sync.dart';
import 'package:tar_lib/component/widget/list/repository/tar_list_repository.dart';

class PersyncListRepository<T extends PersyncListDto>
    implements TarListRepository<T> {
  final PersistentSync<T> repository;
  const PersyncListRepository(this.repository);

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
