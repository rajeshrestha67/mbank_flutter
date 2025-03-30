import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class BrokerPaymentApiSuccessState<T> extends GlobalApiResponseState<T> {
  const BrokerPaymentApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class BrokerServiceChargeApiSuccessState<T> extends GlobalApiResponseState<T> {
  const BrokerServiceChargeApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}