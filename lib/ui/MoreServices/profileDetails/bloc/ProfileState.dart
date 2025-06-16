import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class ProfileApiSuccessState<T> extends GlobalApiResponseState<T> {
  ProfileApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}