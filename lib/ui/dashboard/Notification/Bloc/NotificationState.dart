import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class NotificationDetailsApiSuccessState<T> extends GlobalApiResponseState<T> {
  const NotificationDetailsApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class NotificaitonSeenStatusApiSuccessState<T> extends GlobalApiResponseState<T> {
  const NotificaitonSeenStatusApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class NotificationInboxApiSuccessState<T> extends GlobalApiResponseState<T> {
  const NotificationInboxApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}