import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuthResponse.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/model/LoginData.dart';

import '../../../../../network/repository/AuthRepository.dart';

part 'login_event.dart';

part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  late LoginData loginData;
  final AuthRepository authRepository;

  final String clientId = "VBMRDWEVFV";
  final String clientSecret = "199204";

  LoginBloc({required this.authRepository}) : super(LoginInitial()) {
    on<LoginEvent>(oAuth);
  }

  oAuth(LoginEvent event, Emitter<LoginState> emitter) async {
    if (event is DoLogin) {
      emitter(LoginLoadingState());
      Map<String, String> paramsArgs = <String, String>{
        "grant_type": "password",
        "client_id": ApiConstants.clientId,
        "client_secret": ApiConstants.clientSecret,
        "username": ApiConstants.clientId + event.username,
        "password": event.password,
        //"otp": "",
        "deviceUniqueIdentifier": "dfdffdfdfd"
      };
      final response = await authRepository.oAuth(paramsArgs);
      emitter(LoginSuccessState(oAuthResponse: response));
    }
  }
}
