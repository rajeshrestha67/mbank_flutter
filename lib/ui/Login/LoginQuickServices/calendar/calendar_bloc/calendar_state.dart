import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class CalendarSuccessState<T> extends GlobalApiResponseState<T> {
  const CalendarSuccessState({
    T? data,
    String message = 'Successful.',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}