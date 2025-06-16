import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class FeedbackApiState<T> extends GlobalApiResponseState<T> {
  FeedbackApiState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FeedbackContactUsState<T> extends GlobalApiResponseState<T> {
  FeedbackContactUsState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}