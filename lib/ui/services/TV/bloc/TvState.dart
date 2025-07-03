import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class TvDetailsSuccessState<T> extends GlobalApiResponseState<T> {
  TvDetailsSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}