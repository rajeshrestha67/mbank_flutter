import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class CashbackApiSuccessState<T> extends GlobalApiResponseState<T> {
  CashbackApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}