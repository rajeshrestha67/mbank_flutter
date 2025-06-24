import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ExpressBankTransferBankListApiSuccessState<T> extends GlobalApiResponseState<T> {
  const ExpressBankTransferBankListApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}