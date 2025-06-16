import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class AmountLimitSuccessState<T> extends GlobalApiResponseState<T> {
  AmountLimitSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}