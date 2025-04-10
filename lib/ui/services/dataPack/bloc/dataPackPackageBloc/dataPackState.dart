import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class DataPackFetchPackagesSuccessState<T> extends GlobalApiResponseState<T> {
  const DataPackFetchPackagesSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class DataPackPaymentSuccessState<T> extends GlobalApiResponseState<T> {
  const DataPackPaymentSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}