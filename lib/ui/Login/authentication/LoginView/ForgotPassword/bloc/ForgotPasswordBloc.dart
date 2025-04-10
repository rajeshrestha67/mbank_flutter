import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordEvent.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/bloc/ForgotPasswordState.dart';
import 'package:mbank_app_flutter/ui/Login/authentication/LoginView/ForgotPassword/repository/ForgotPasswordRepository.dart';

class ForgotPasswordBloc extends Bloc<ForgotPasswordEvent, GlobalApiResponseState> {
  ForgotPasswordRepository repository;

  ForgotPasswordBloc({required this.repository}) : super(const InitialState()) {
    on<ForgotPasswordOtpRequestEvent>(requestOtp);
    on<VerifyOtpRequestEvent>(verifyOtp);
    on<SetNewMPinRequestEvent>(setNewMPin);
  }

  requestOtp(ForgotPasswordEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is ForgotPasswordOtpRequestEvent) {
      emitter(const ApiLoadingState());
      try {
        Map<String, String> params = {
          'clientId': AppConstants.clientId,
          'mobileNumber': event.forgotPasswordPojo.mobileNumber,
          'accountNumber': event.forgotPasswordPojo.accountNumber,
          'smsReadToken': "", //see how to generate this token in Native project
        };

        ApiResult<OtpRequestResponse> response = await repository.requestOtp(params);
        response.when(success: (OtpRequestResponse requestOtpResponse) async {
          emitter(ForgotPasswordOtpRequestSuccessState<OtpRequestResponse>(data: requestOtpResponse));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  verifyOtp(ForgotPasswordEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is VerifyOtpRequestEvent) {
      emitter(const ApiLoadingState());
      try {
        Map<String, String> params = {
          'clientId': AppConstants.clientId,
          'mobileNumber': event.mobileNumber,
          'otp': event.otp,
        };

        ApiResult<OtpRequestResponse> response = await repository.verifyOtp(params);
        response.when(success: (OtpRequestResponse requestOtpResponse) async {
          emitter(VerifyOtpSuccessState<OtpRequestResponse>(data: requestOtpResponse));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  setNewMPin(ForgotPasswordEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is SetNewMPinRequestEvent) {
      emitter(const ApiLoadingState());
      try {
        Map<String, String> params = {
          'clientId': AppConstants.clientId,
          'mobileNumber': event.mobileNumber,
          'otp': event.otp,
          'mPin': event.mPin,
        };

        ApiResult<OtpRequestResponse> response = await repository.setNewMPin(params);
        response.when(success: (OtpRequestResponse requestOtpResponse) async {
          emitter(SetNewMPinSuccessState<OtpRequestResponse>(data: requestOtpResponse));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}
