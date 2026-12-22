extension ListExtensions<E> on List<E> {
  void addSafely(E? value) {
    if (value == null) return;
    add(value);
  }

  E? removeLastOrNull() {
    return isNotEmpty ? removeLast() : null;
  }

  void upsert(List<E> newList, dynamic Function(E item) idSelector) {
    final map = {for (var item in this) idSelector(item): item};
    for (var item in newList) {
      map[idSelector(item)] = item;
    }
    clear();
    addAll(map.values);
  }

  void upsertBegin(
    List<E> newList,
    dynamic Function(E item) idSelector, {
    toBegin = true,
  }) {
    final items = immutableUpsert(newList, idSelector, toBegin: toBegin);
    clear();
    addAll(items);
  }

  List<E> immutableUpsert(
    List<E> newList,
    dynamic Function(E item) idSelector, {
    toBegin = true,
  }) {
    final newIds = newList.map(idSelector).toSet();
    final cleanList = where((it) => !newIds.contains(idSelector(it)));
    return toBegin ? [...newList, ...cleanList] : [...cleanList, ...newList];
  }

  void removeBy(List<E> removeList, dynamic Function(E item) idSelector) {
    final idsToRemove = removeList.map(idSelector).toSet();
    removeWhere((it) => !idsToRemove.contains(idSelector(it)));
  }
}
