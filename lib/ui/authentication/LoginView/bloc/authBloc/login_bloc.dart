import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/ExceptionManager.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/model/LoginData.dart';

import '../../../../../network/repository/AuthRepository.dart';
import '../../../../../support/utils/EncryptionHelper.dart';

part 'login_event.dart';

part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, ApiResponseState> {
  late LoginData loginData;
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(ApiResponseState.loading("")) {
    on<LoginEvent>(oAuth);
  }

  oAuth(LoginEvent event, Emitter<ApiResponseState> emitter) async {
    if (event is DoLogin) {
      emitter(ApiResponseState.loading("logging in"));
      var paramsArgs = {
        'grant_type': 'password',
        'client_id': AppConstants.clientId,
        'client_secret': AppConstants.clientSecret,
        'username': AppConstants.clientId + event.username,
        'password': event.password,
        //"otp": "",
        'deviceUniqueIdentifier': "dfdffdfdfd"
      };
      try {
        final response = await authRepository.oAuth(paramsArgs);
        if (response != null) {
          SharedPreferenceManager.setOAuth(response);
          emitter(ApiResponseState.completed(response));
          SharedPreferenceManager.setMpin(event.password);
          // String encryptedPassword = EncryptionHelper.encryptString(event.password);
          SharedPreferenceManager.setMpinForEnableBiometric(event.password);


        } else {
          emitter(ApiResponseState.error(Strings.pleaseTryAgain));
        }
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
