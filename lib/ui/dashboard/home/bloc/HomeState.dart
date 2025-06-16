import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class CategorySuccessState<T> extends GlobalApiResponseState<T> {
  CategorySuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class BankingServiceSuccessState<T> extends GlobalApiResponseState<T> {
  BankingServiceSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}