import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class InternetGenericPackagesSuccessState<T> extends GlobalApiResponseState<T> {
  InternetGenericPackagesSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class InternetGeneralPackagesSuccessState<T> extends GlobalApiResponseState<T> {
  InternetGeneralPackagesSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class InternetPaymentSuccessState<T> extends GlobalApiResponseState<T> {
  InternetPaymentSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}