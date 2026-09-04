import 'package:persistent_sync/data/filter_dto.dart';

abstract class PersyncDao<T> {
  dynamic persyncStatus;

  Future<T?> createItem(T item) => Future.value();

  Future<List<T>?> createItems(List<T> items) => Future.value();

  Future<T?> getItem({dynamic filter}) => Future.value();

  Future<List<T>?> getItems({PersyncFilterDto? filter}) => Future.value();

  Future<T?> upsertItem(T item) => Future.value();

  Future<List<T>?> upsertItems(List<T> items) => Future.value();

  Future<List<T>?> deleteItems({dynamic filter}) => Future.value();
}
