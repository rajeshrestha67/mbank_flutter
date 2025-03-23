import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class AccountFetchSuccessState<T> extends GlobalApiResponseState<T> {
  AccountFetchSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FetchCustomerDetailsSuccessState<T> extends GlobalApiResponseState<T> {
  FetchCustomerDetailsSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}