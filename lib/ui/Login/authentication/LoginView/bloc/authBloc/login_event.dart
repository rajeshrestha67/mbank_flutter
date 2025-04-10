part of 'login_bloc.dart';

abstract class LoginEvent {
  const LoginEvent();
}

class DoLogin extends LoginEvent {
  final String username;
  final String password;
  final String otp;
  final String deviceId;

  DoLogin({required this.username, required this.password, required this.otp,
  required this.deviceId});
}
