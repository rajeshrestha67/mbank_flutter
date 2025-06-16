import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class OtpVerificationApiSuccessState<T> extends GlobalApiResponseState<T> {
  OtpVerificationApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}