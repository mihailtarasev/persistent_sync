<!--
This README describes the package. If you publish this package to pub.dev,
this README's contents appear on the landing page for your package.

For information about how to write a good package README, see the guide for
[writing package pages](https://dart.dev/tools/pub/writing-package-pages).

For general information about developing packages, see the Dart guide for
[creating packages](https://dart.dev/guides/libraries/create-packages)
and the Flutter guide for
[developing packages and plugins](https://flutter.dev/to/develop-packages).
-->


КЕШИРОВАНИЕ ЛОКАЛЬНЫЙ И ВНЕШНИЙ РЕПОЗИТОРИЙ
Локальный репозиторий кеширует Инкогнито и Пользователя Внешнего репозитория (ПВР)
Инкогнито для userId == 0, иначе ПВР
Алгоритм кеширования:
Для Инкогнито, _cached берет из Drift
Для ПВЗ:
_cached берет из Drift, если есть данные,
иначе запрашивает данные с (Внешнего Репозитория) и пишет в Drift
LogOut стирает данные ПВР из Drift, для синхронизации кеш и ПВР

TODO: Put a short description of the package here that helps potential users
know whether this package might be useful for them.

## Features

TODO: List what your package can do. Maybe include images, gifs, or videos.

## Getting started

TODO: List prerequisites and provide or point to information on how to
start using the package.

## Usage

TODO: Include short and useful examples for package users. Add longer examples
to `/example` folder.

```dart
const like = 'sample';
```

## Additional information

TODO: Tell users more about the package: where to find more information, how to
contribute to the package, how to file issues, what response they can expect
from the package authors, and more.
