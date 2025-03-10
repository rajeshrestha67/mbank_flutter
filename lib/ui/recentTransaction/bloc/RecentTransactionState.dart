import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class RecentTransactionApiSuccessState<T> extends GlobalApiResponseState<T> {
  const RecentTransactionApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}