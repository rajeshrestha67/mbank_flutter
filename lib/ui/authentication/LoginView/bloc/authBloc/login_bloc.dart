import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuthResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponse.dart';
import 'package:mbank_app_flutter/support/exceptions/ExceptionManager.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/model/LoginData.dart';

import '../../../../../network/repository/AuthRepository.dart';

part 'login_event.dart';

part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, ApiResponse>{
  late LoginData loginData;
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(ApiResponse.loading("")) {
    on<LoginEvent>(oAuth);
  }

  oAuth(LoginEvent event, Emitter<ApiResponse> emitter) async {
    if (event is DoLogin) {
      emitter(ApiResponse.loading("logging in"));
     var paramsArgs ={
        'grant_type': 'password',
        'client_id': ApiConstants.clientId,
        'client_secret': ApiConstants.clientSecret,
        'username': ApiConstants.clientId + event.username,
        'password': event.password,
        //"otp": "",
        'deviceUniqueIdentifier': "dfdffdfdfd"
      };
      try {
        final response = await authRepository.oAuth(paramsArgs);
        emitter(ApiResponse.completed(response));
      } catch (e) {
        //emitter(ApiResponse.error(e.toString()));
      }
    }
  }
}


/*
Map<String, String> paramsArgs = <String, String>{
  "grant_type": "password",
  "client_id": ApiConstants.clientId,
  "client_secret": ApiConstants.clientSecret,
  "username": ApiConstants.clientId + event.username,
  "password": event.password,
  //"otp": "",
  "deviceUniqueIdentifier": "dfdffdfdfd"
};*/
