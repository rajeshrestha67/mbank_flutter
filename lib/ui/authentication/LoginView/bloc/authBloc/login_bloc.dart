import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/network/apiResponse/OAuth.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/bloc/authBloc/login_state.dart';
import 'package:mbank_app_flutter/ui/authentication/LoginView/model/LoginData.dart';

import '../../../../../network/repository/AuthRepository.dart';

part 'login_event.dart';

class LoginBloc extends Bloc<LoginEvent, GlobalApiResponseState> {
  late LoginData loginData;
  final AuthRepository authRepository;

  LoginBloc({required this.authRepository}) : super(const InitialState()) {
    on<LoginEvent>(oAuth);
  }

  oAuth(LoginEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is DoLogin) {
      emitter(const ApiLoadingState());
      var paramsArgs = {
        'grant_type': 'password',
        'client_id': AppConstants.clientId,
        'client_secret': AppConstants.clientSecret,
        'username': AppConstants.clientId + event.username,
        'password': event.password,
        'deviceUniqueIdentifier': event.deviceId
      };
      if (event.otp.isNotEmpty) {
        paramsArgs['otp'] = event.otp;
      }
      try {
        ApiResult<OAuth> apiResult = await authRepository.oAuth(paramsArgs);
        apiResult.when(success: (OAuth oauth) async {
          SharedPreferenceManager.setOAuth(oauth);
          SharedPreferenceManager.setMpin(event.password);
          SharedPreferenceManager.setUserNumber(event.username);
          SharedPreferenceManager.setDeviceId(event.deviceId);
          // String encryptedPassword = EncryptionHelper.encryptString(event.password);
          SharedPreferenceManager.setMpinForEnableBiometric(event.password);
          emitter(LoginOAuthSuccessState(data: oauth));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}
