import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ServiceChargeApiSuccessState<T> extends GlobalApiResponseState<T> {
  const ServiceChargeApiSuccessState({
    T? data,
    String message = 'Successful.',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}