import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class KhanepaniCounterListApiSuccessState<T> extends GlobalApiResponseState<T> {
  const KhanepaniCounterListApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}