import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class LoadFundBankListApiSuccessState<T> extends GlobalApiResponseState<T> {
  const LoadFundBankListApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}