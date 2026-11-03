import 'dart:io';
import 'package:dart_frog/dart_frog.dart';
import 'package:shared_models/shared_models.dart';

final List<User> _userDB = [
  const User(id: '1', name: 'Alice Silva', email: 'alice@exemplo.com'),
];

Future<Response> onRequest(RequestContext context) async {
  return switch (context.request.method) {
    HttpMethod.get => _getUsers(context),
    HttpMethod.post => _createUser(context),
    _ => Future.value(Response(statusCode: HttpStatus.methodNotAllowed)),
  };
}

Future<Response> _getUsers(RequestContext context) async {
  final payload = _userDB.map((user) => user.toJson()).toList();
  return Response.json(body: payload);
}

Future<Response> _createUser(RequestContext context) async {
  try {
    final body = await context.request.json() as Map<String, dynamic>;
    final newUser = User.fromJson(body);
    _userDB.add(newUser);
    return Response.json(
      statusCode: HttpStatus.created,
      body: newUser.toJson(),
    );
  } catch (e) {
    return Response.json(
      statusCode: HttpStatus.badRequest,
      body: {'error': 'Formato de payload inválido: $e'}
    );
  }
}
