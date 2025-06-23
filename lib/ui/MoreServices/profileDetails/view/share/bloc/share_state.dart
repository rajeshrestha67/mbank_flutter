import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ShareApiSuccessState<T> extends GlobalApiResponseState<T> {
  ShareApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}