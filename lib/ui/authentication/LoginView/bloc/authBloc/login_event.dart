part of 'login_bloc.dart';

abstract class LoginEvent {
  const LoginEvent();
}

class DoLogin extends LoginEvent {
  final String username;
  final String password;

  DoLogin({required this.username, required this.password});
}
