import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ForgotPasswordOtpRequestSuccessState<T> extends GlobalApiResponseState<T> {
  ForgotPasswordOtpRequestSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class VerifyOtpSuccessState<T> extends GlobalApiResponseState<T> {
  VerifyOtpSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}