import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class AccountValidationSuccessState<T> extends GlobalApiResponseState<T> {
  AccountValidationSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class OtpCheckSuccessState<T> extends GlobalApiResponseState<T> {
  OtpCheckSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FundTransferPaymentSuccessState<T> extends GlobalApiResponseState<T> {
  FundTransferPaymentSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
