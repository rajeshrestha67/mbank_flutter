import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class TrafficDetailsSuccessState<T> extends GlobalApiResponseState<T> {
  TrafficDetailsSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class TrafficFiscalYearSuccessState<T> extends GlobalApiResponseState<T> {
  TrafficFiscalYearSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class TrafficPaymentSuccessState<T> extends GlobalApiResponseState<T> {
  TrafficPaymentSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
