import 'package:executavel/data/user_repository.dart';
import 'package:executavel/users/bloc/user_bloc.dart';
import 'package:executavel/users/bloc/user_event.dart';
import 'package:executavel/users/bloc/user_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  final String apiBaseUrl =
      (!kIsWeb && defaultTargetPlatform == TargetPlatform.android)
      ? 'http://10.0.2.2:8080'
      : 'http://localhost:8080';

  final userRepository = UserRepository(baseURL: apiBaseUrl);

  runApp(
    RepositoryProvider.value(
      value: userRepository,
      child: BlocProvider(
        create: (context) =>
            UserBloc(userRepository: context.read<UserRepository>())
              ..add(UserLoadRequested()),
        child: const MaterialApp(
          home: UsersPage(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    ),
  );
}

class UsersPage extends StatelessWidget {
  const new({super.key});

  void _showAddUserDialog(BuildContext context) {
    final nameController = TextEditingController();
    final emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Novo Usuário'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nome'),
            ),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(labelText: 'E-mail'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  emailController.text.isNotEmpty) {
                context.read<UserBloc>().add(
                  UserCreateSubmitted(
                    name: nameController.text,
                    email: emailController.text,
                  ),
                );
                Navigator.pop(dialogContext);
              }
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Usuários Fullstack Dart')),
      body: BlocConsumer<UserBloc, UserState>(
        listener: (context, state) {
          if (state.status == UserStatus.failure &&
              state.errorMessage != null) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          }
        },
        builder: (context, state) {
          return switch (state.status) {
            UserStatus.initial || UserStatus.loading => const Center(
              child: CircularProgressIndicator(),
            ),
            UserStatus.failure => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Falha ao carregar lista.'),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () =>
                        context.read<UserBloc>().add(UserLoadRequested()),
                    child: const Text('Tentar novamente'),
                  ),
                ],
              ),
            ),
            UserStatus.success =>
              state.users.isEmpty
                  ? const Center(child: Text('Nenhum usuário cadastrado.'))
                  : ListView.builder(
                      itemCount: state.users.length,
                      itemBuilder: (context, index) {
                        final user = state.users[index];
                        return ListTile(
                          leading: CircleAvatar(child: Text(user.name[0])),
                          title: Text(user.name),
                          subtitle: Text(user.email),
                          trailing: Text(
                            '#${user.id}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        );
                      },
                    ),
          };
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddUserDialog(context),
        child: const Icon(Icons.person_add),
      ),
    );
  }
}
