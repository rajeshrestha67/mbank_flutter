import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ExpressBankTransferBankListApiSuccessState<T> extends GlobalApiResponseState<T> {
  const ExpressBankTransferBankListApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class ExpressBankTransferValidationApiSuccessState<T> extends GlobalApiResponseState<T> {
  const ExpressBankTransferValidationApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class ExpressBankTransferPaymentApiSuccessState<T> extends GlobalApiResponseState<T> {
  const ExpressBankTransferPaymentApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}