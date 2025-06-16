import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ProductApiSuccessState<T> extends GlobalApiResponseState<T> {
  ProductApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class ServiceDetailApiSuccessState<T> extends GlobalApiResponseState<T> {
  ServiceDetailApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}


class LoanProductApiSuccessState<T> extends GlobalApiResponseState<T> {
  LoanProductApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}