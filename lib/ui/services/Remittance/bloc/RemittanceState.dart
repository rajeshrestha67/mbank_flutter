import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class RemittanceServiceProviderApiSuccessState<T> extends GlobalApiResponseState<T> {
  const RemittanceServiceProviderApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class RemittanceReceiveRemitApiSuccessState<T> extends GlobalApiResponseState<T> {
  const RemittanceReceiveRemitApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}