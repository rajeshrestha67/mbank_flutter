import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class EventApiSuccessState<T> extends GlobalApiResponseState<T> {
  EventApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}