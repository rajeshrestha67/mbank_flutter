import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class LoadFundDetailsApiSuccessState<T> extends GlobalApiResponseState<T> {
  const LoadFundDetailsApiSuccessState({
    T? data,
    String message = 'Successful.',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}