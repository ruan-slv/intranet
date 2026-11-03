import 'package:shared_models/shared_models.dart';

enum UserStatus { initial, loading, success, failure }

class UserState {
  final UserStatus status;
  final List<User> users;
  final String? errorMessage;

  const UserState({
    this.status = UserStatus.initial,
    this.users = const [],
    this.errorMessage,
  });

  UserState copyWith({
    UserStatus? status,
    List<User>? users,
    String? errorMessage,
  }) {
    return UserState(
      status: status ?? this.status,
      users: users ?? this.users,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
