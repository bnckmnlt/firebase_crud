part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthCurrentUser extends AuthEvent {}

final class AuthStarted extends AuthEvent {}

final class AuthSignup extends AuthEvent {
  final String name;
  final String email;
  final String password;

  AuthSignup({
    required this.name,
    required this.email,
    required this.password,
  });
}

final class AuthLogin extends AuthEvent {
  final String email;
  final String password;

  AuthLogin({
    required this.email,
    required this.password,
  });
}
