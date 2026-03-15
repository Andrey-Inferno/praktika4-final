import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/user.dart';
import '../models/pet.dart';

class PetstoreService {
  final String baseUrl = 'https://petstore.swagger.io/v2';

  Future<User> getUser(String username) async {
    final response = await http.get(
      Uri.parse('$baseUrl/user/$username'),
      headers: {
        'Accept': 'application/json',
      },
    ).timeout(Duration(seconds: 15));

    _checkResponse(response);

    final data = jsonDecode(utf8.decode(response.bodyBytes));
    return User.fromJson(data);
  }

  Future<void> createUser(User user) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/user'),
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Accept': 'application/json',
          },
          body: jsonEncode(user.toJson()),
        )
        .timeout(Duration(seconds: 15));

    _checkResponse(response);
  }

  Future<void> updateUser(User user) async {
    final response = await http
        .put(
          Uri.parse('$baseUrl/user/${user.username}'),
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Accept': 'application/json',
          },
          body: jsonEncode(user.toJson()),
        )
        .timeout(Duration(seconds: 15));

    _checkResponse(response);
  }

  Future<void> deleteUser(String username) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/user/$username'),
      headers: {
        'Accept': 'application/json',
      },
    ).timeout(Duration(seconds: 15));

    _checkResponse(response);
  }

  Future<Pet> getPet(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/pet/$id'),
      headers: {
        'Accept': 'application/json',
      },
    ).timeout(Duration(seconds: 15));

    _checkResponse(response);

    final data = jsonDecode(utf8.decode(response.bodyBytes));
    return Pet.fromJson(data);
  }

  Future<void> createPet(Pet pet) async {
    final response = await http
        .post(
          Uri.parse('$baseUrl/pet'),
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Accept': 'application/json',
          },
          body: jsonEncode(pet.toJson()),
        )
        .timeout(Duration(seconds: 15));

    _checkResponse(response);
  }

  Future<void> updatePet(Pet pet) async {
    final response = await http
        .put(
          Uri.parse('$baseUrl/pet'),
          headers: {
            'Content-Type': 'application/json; charset=UTF-8',
            'Accept': 'application/json',
          },
          body: jsonEncode(pet.toJson()),
        )
        .timeout(Duration(seconds: 15));

    _checkResponse(response);
  }

  Future<void> deletePet(int id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/pet/$id'),
      headers: {
        'Accept': 'application/json',
      },
    ).timeout(Duration(seconds: 15));

    _checkResponse(response);
  }

  void _checkResponse(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception(
          'Ошибка запроса: ${response.statusCode} ${response.body}');
    }
  }

  void close() {}
}
