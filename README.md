# Практическая работа №4 по Dart

Итоговая практическая работа по работе с Petstore Swagger API.

## В проекте реализованы:

- модели объектов с сериализацией и десериализацией;
- отдельный сервис для работы с API;
- консольный интерфейс для выполнения команд;
- обработка ошибок при запросах.

## Структура проекта

- `bin/main.dart` — точка входа и консольный интерфейс
- `lib/models/user.dart` — модель пользователя
- `lib/models/category.dart` — модель категории
- `lib/models/tag.dart` — модель тега
- `lib/models/pet.dart` — модель питомца
- `lib/services/petstore_service.dart` — логика работы с API
- `pubspec.yaml` — зависимости проекта

## Доступные команды

- `help`
- `get user <username>`
- `get pet <id>`
- `delete user <username>`
- `delete pet <id>`
- `add user`
- `add pet`
- `update user`
- `update pet`
- `exit`