sealed class UserEvent {}

class UserLoadRequested extends UserEvent {}

class UserCreateSubmitted extends UserEvent {
  final String name;
  final String email;

  UserCreateSubmitted({required this.name, required this.email});
}
