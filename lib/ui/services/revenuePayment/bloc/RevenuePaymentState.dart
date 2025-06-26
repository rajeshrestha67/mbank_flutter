import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class RevenueDetailsSuccessState<T> extends GlobalApiResponseState<T> {
  RevenueDetailsSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}