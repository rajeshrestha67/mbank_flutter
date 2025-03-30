import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class FetchCustomerDetailFromApiSuccessState<T> extends GlobalApiResponseState<T> {
  FetchCustomerDetailFromApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FetchCustomerDetailFromDbSuccessState<T> extends GlobalApiResponseState<T> {
  FetchCustomerDetailFromDbSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}