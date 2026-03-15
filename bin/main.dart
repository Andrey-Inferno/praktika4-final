import 'dart:convert';
import 'dart:io';

import 'package:praktika4_final/models/category.dart';
import 'package:praktika4_final/models/pet.dart';
import 'package:praktika4_final/models/tag.dart';
import 'package:praktika4_final/models/user.dart';
import 'package:praktika4_final/services/petstore_service.dart';

String readString(String label) {
  stdout.write('$label: ');
  return stdin.readLineSync(encoding: utf8) ?? '';
}

int readInt(String label) {
  stdout.write('$label: ');
  return int.tryParse(stdin.readLineSync(encoding: utf8) ?? '') ?? 0;
}

List<String> readStringList(String label) {
  stdout.write('$label (через запятую): ');
  String input = stdin.readLineSync(encoding: utf8) ?? '';

  if (input.trim().isEmpty) {
    return [];
  }

  return input
      .split(',')
      .map((e) => e.trim())
      .where((e) => e.isNotEmpty)
      .toList();
}

User inputUser() {
  int id = readInt('ID');
  String username = readString('Username');
  String firstName = readString('Имя');
  String lastName = readString('Фамилия');
  String email = readString('Email');
  String password = readString('Пароль');
  String phone = readString('Телефон');
  int userStatus = readInt('Статус пользователя');

  return User(
    id: id,
    username: username,
    firstName: firstName,
    lastName: lastName,
    email: email,
    password: password,
    phone: phone,
    userStatus: userStatus,
  );
}

Pet inputPet() {
  int id = readInt('ID питомца');
  int categoryId = readInt('ID категории');
  String categoryName = readString('Название категории');
  String name = readString('Имя питомца');
  List<String> photoUrls = readStringList('Ссылки на фото');
  int tagId = readInt('ID тега');
  String tagName = readString('Название тега');
  String status = readString('Статус');

  List<Tag> tags = [];
  if (tagName.isNotEmpty) {
    tags.add(Tag(id: tagId, name: tagName));
  }

  return Pet(
    id: id,
    category: Category(id: categoryId, name: categoryName),
    name: name,
    photoUrls: photoUrls,
    tags: tags,
    status: status,
  );
}

void printHelp() {
  print('');
  print('Доступные команды:');
  print('help');
  print('get user <username>');
  print('get pet <id>');
  print('delete user <username>');
  print('delete pet <id>');
  print('add user');
  print('add pet');
  print('update user');
  print('update pet');
  print('exit');
}

String clearErrorText(Object e) {
  return e.toString().replaceFirst('Exception: ', '');
}

Future<void> handleCommand(String command, PetstoreService service) async {
  List<String> parts = command.trim().split(RegExp(r'\s+'));

  if (parts.isEmpty || parts[0].isEmpty) {
    return;
  }

  String action = parts[0].toLowerCase();

  switch (action) {
    case 'help':
      printHelp();
      break;

    case 'get':
      if (parts.length < 3) {
        print('Пример: get user testuser или get pet 10');
        return;
      }

      if (parts[1].toLowerCase() == 'user') {
        User user = await service.getUser(parts[2]);
        print(user);
      } else if (parts[1].toLowerCase() == 'pet') {
        int? id = int.tryParse(parts[2]);
        if (id == null) {
          print('ID питомца должен быть числом');
          return;
        }

        Pet pet = await service.getPet(id);
        print(pet);
      } else {
        print('Неизвестный тип объекта');
      }
      break;

    case 'delete':
      if (parts.length < 3) {
        print('Пример: delete user testuser или delete pet 10');
        return;
      }

      if (parts[1].toLowerCase() == 'user') {
        await service.deleteUser(parts[2]);
        print('Пользователь удален');
      } else if (parts[1].toLowerCase() == 'pet') {
        int? id = int.tryParse(parts[2]);
        if (id == null) {
          print('ID питомца должен быть числом');
          return;
        }

        await service.deletePet(id);
        print('Питомец удален');
      } else {
        print('Неизвестный тип объекта');
      }
      break;

    case 'add':
      if (parts.length < 2) {
        print('Пример: add user или add pet');
        return;
      }

      if (parts[1].toLowerCase() == 'user') {
        User user = inputUser();
        await service.createUser(user);
        print('Пользователь добавлен');
      } else if (parts[1].toLowerCase() == 'pet') {
        Pet pet = inputPet();
        await service.createPet(pet);
        print('Питомец добавлен');
      } else {
        print('Неизвестный тип объекта');
      }
      break;

    case 'update':
      if (parts.length < 2) {
        print('Пример: update user или update pet');
        return;
      }

      if (parts[1].toLowerCase() == 'user') {
        User user = inputUser();
        await service.updateUser(user);
        print('Пользователь обновлен');
      } else if (parts[1].toLowerCase() == 'pet') {
        Pet pet = inputPet();
        await service.updatePet(pet);
        print('Питомец обновлен');
      } else {
        print('Неизвестный тип объекта');
      }
      break;

    default:
      print('Неизвестная команда. Введите help');
  }
}

Future<void> main() async {
  PetstoreService service = PetstoreService();

  print('Практическая работа №4');
  print('Консоль для работы с API');
  printHelp();

  try {
    while (true) {
      stdout.write('\nВведите команду: ');
      String command = stdin.readLineSync(encoding: utf8) ?? '';

      if (command.trim().toLowerCase() == 'exit') {
        print('Работа завершена');
        break;
      }

      try {
        await handleCommand(command, service);
      } catch (e) {
        print('Ошибка: ${clearErrorText(e)}');
      }
    }
  } finally {
    service.close();
  }
}
