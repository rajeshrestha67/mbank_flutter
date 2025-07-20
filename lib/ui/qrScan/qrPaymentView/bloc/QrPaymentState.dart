import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class QrPaymentApiSuccessState<T> extends GlobalApiResponseState<T> {
  QrPaymentApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class QrETellerApiSuccessState<T> extends GlobalApiResponseState<T> {
  QrETellerApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}


class QPayDetailFetchApiSuccessState<T> extends GlobalApiResponseState<T> {
  QPayDetailFetchApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class QPayCheckOtpSuccessState<T> extends GlobalApiResponseState<T> {
  QPayCheckOtpSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

