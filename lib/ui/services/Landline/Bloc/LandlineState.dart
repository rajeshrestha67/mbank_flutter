import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class LandLineTopUpApiSuccessState<T> extends GlobalApiResponseState<T> {
  const LandLineTopUpApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}