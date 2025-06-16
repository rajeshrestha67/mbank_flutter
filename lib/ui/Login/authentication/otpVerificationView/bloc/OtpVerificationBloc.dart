import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/otpVerificationView/bloc/OtpVerificationApiState.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/otpVerificationView/bloc/OtpVerificationEvent.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/otpVerificationView/repository/OtpVerificationRepository.dart';

class OtpVerificationBloc extends Bloc<OtpVerificationEvent, GlobalApiResponseState> {
  final OtpVerificationRepository otpVerificationRepository;

  OtpVerificationBloc({required this.otpVerificationRepository}) : super(const InitialState()) {
    on<OtpVerificationEventRequest>(otpVerification);
  }

  otpVerification(OtpVerificationEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is OtpVerificationEventRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'otp': event.otp,
        'username': AppConstants.clientId + event.username,
        'password': event.password,
        'deviceUniqueIdentifier': "deviceUniqueIdentifier", //event.deviceId,
        'grant_type': ApiConstants.grantType,
        'client_id': AppConstants.clientId,
        'client_secret': AppConstants.clientSecret,
      };
      try {
        ApiResult<DefaultResponse> defaultResponse = await otpVerificationRepository.feedBack(params, null);
        defaultResponse.when(
          success: (DefaultResponse response) async {
            emitter(OtpVerificationApiSuccessState(data: response));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}
