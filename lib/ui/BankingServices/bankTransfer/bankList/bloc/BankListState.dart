import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class BankListSuccessState<T> extends GlobalApiResponseState<T> {
  BankListSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}