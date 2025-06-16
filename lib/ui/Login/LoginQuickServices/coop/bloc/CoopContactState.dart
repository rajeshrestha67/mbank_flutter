import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class CoopContactDetailSuccessState<T> extends GlobalApiResponseState<T> {
  CoopContactDetailSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}