import 'package:flutter/foundation.dart';

class PersyncExcept implements Exception {
  final String _target;
  const PersyncExcept(this._target);
  String get prefix => 'Persync Exception: $_target';
  void printMsg() {
    if (kDebugMode) print(toString());
  }
}
