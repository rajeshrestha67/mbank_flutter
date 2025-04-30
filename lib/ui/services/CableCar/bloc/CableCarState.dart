import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class CableCarDetailsApiSuccessState<T> extends GlobalApiResponseState<T> {
  const CableCarDetailsApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}