import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ChangeMpinApiSuccessState<T> extends GlobalApiResponseState<T> {
  const ChangeMpinApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}