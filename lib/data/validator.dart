import 'package:persistent_sync/interface/persync_validator_interface.dart';

class PersyncValidator<T> implements PersyncValidatorInterface<T> {
  PersyncValidator();

  @override
  Future<void> createItem(T item) => Future.value();

  @override
  Future<void> createItems(List<T> items) => Future.value();

  @override
  Future<void> getItem({dynamic filter}) => Future.value();

  @override
  Future<void> getItems({dynamic filter}) => Future.value();

  @override
  Future<void> upsertItem(T item) => Future.value();

  @override
  Future<void> upsertItems(List<T> items) => Future.value();

  @override
  Future<void> deleteItems({dynamic filter}) => Future.value();

  @override
  Future<void> deleteCache({dynamic filter}) => Future.value();
}
