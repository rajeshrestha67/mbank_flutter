import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ValidationAndFetchChargeSuccessState<T> extends GlobalApiResponseState<T> {
  ValidationAndFetchChargeSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}


class CheckOtpSuccessState<T> extends GlobalApiResponseState<T> {
  CheckOtpSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class BankTransferPaymentSuccessState<T> extends GlobalApiResponseState<T> {
  BankTransferPaymentSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}