import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class LoginOAuthSuccessState<T> extends GlobalApiResponseState<T> {
  LoginOAuthSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
