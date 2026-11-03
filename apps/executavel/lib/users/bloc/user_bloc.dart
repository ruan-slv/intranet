import 'package:executavel/data/user_repository.dart';
import 'package:executavel/users/bloc/user_event.dart';
import 'package:executavel/users/bloc/user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _userRepository;

  UserBloc({required this._userRepository})
    : super(const UserState()) {
    on<UserLoadRequested>(_onUserLoadRequested);
    on<UserCreateSubmitted>(_onUserCreateSubmitted);
  }

  Future<void> _onUserLoadRequested(
    UserLoadRequested event,
    Emitter<UserState> emit,
  ) async {
    emit(state.copyWith(status: UserStatus.loading));
    try {
      final users = await _userRepository.fetchUsers();
      emit(state.copyWith(status: UserStatus.success, users: users));
    } catch (e) {
      emit(
        state.copyWith(status: UserStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> _onUserCreateSubmitted(
    UserCreateSubmitted event,
    Emitter<UserState> emit,
  ) async {
    try {
      final newUser = await _userRepository.createUser(event.name, event.email);
      emit(
        state.copyWith(
          status: UserStatus.success,
          users: [...state.users, newUser],
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(status: UserStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
