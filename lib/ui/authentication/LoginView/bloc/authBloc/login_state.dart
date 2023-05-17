part of 'login_bloc.dart';

class LoginState extends Equatable {
  LoginState();

  @override
  List<Object?> get props => [];
}

class LoginInitial extends LoginState {
  @override
  List<Object> get props => [];
}

class LoginLoadingState extends LoginState {
  @override
  List<Object?> get props => [];
}

class LoginSuccessState extends LoginState {
  final OAuthResponse oAuthResponse;

  LoginSuccessState({required this.oAuthResponse});

  @override
  List<Object?> get props => [];
}

class LoginErrorState extends LoginState {
  final String message;

  LoginErrorState({required this.message});

  @override
  List<Object?> get props => [];
}
