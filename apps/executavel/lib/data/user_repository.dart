import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_models/shared_models.dart';

class UserRepository {
  final String baseURL;
  final http.Client _httpClient;

  UserRepository({required this.baseURL, http.Client? httpClient})
    : _httpClient = httpClient ?? http.Client();

  Future<List<User>> fetchUsers() async {
    final response = await _httpClient.get(Uri.parse('$baseURL/users'));

    if (response.statusCode == 200) {
      final List<dynamic> listJson = jsonDecode(response.body) as List<dynamic>;
      return listJson
          .map((item) => User.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Erro ao buscar usuários da api: ${response.statusCode}');
    }
  }

  Future<User> createUser(String name, String email) async {
    final newUser = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
    );

    final response = await _httpClient.post(
      Uri.parse('$baseURL/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(newUser.toJson()),
    );

    if (response.statusCode == 201) {
      return User.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      throw Exception('Erro ao criar usuário: ${response.statusCode}');
    }
  }
}
