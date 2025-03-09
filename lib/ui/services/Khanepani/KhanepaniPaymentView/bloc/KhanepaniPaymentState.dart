import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class KhanepaniPaymentApiSuccessState<T> extends GlobalApiResponseState<T> {
  const KhanepaniPaymentApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}