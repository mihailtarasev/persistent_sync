import 'package:persistent_sync/exception/persync_except.dart';

mixin PersyncDao<T> {
  dynamic persyncStatus;

  Future<T?> createItem(T item) => throw PersyncExcept(toString());

  Future<List<T>?> createItems(List<T> items) =>
      throw PersyncExcept(toString());

  Future<T?> getItem({dynamic filter}) => throw PersyncExcept(toString());

  Future<List<T>?> getItems({dynamic filter}) =>
      throw PersyncExcept(toString());

  Future<T?> upsertItem(T item) => throw PersyncExcept(toString());

  Future<List<T>?> upsertItems(List<T> items) =>
      throw PersyncExcept(toString());

  Future<List<T>?> deleteItems({dynamic filter}) =>
      throw PersyncExcept(toString());

  Future<List<T>?> deleteCache({dynamic filter}) =>
      throw PersyncExcept(toString());
}
