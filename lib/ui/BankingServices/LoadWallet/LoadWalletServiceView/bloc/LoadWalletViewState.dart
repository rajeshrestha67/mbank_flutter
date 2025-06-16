import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class FetchWalletListApiSuccessState<T> extends GlobalApiResponseState<T> {
  FetchWalletListApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

