import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class QrPaymentApiSuccessState<T> extends GlobalApiResponseState<T> {
  QrPaymentApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
