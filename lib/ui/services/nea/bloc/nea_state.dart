
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class NeaDetailsFetchSuccessState<T> extends GlobalApiResponseState<T> {
  NeaDetailsFetchSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class NeaBillPaymentSuccessState<T> extends GlobalApiResponseState<T> {
  NeaBillPaymentSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}