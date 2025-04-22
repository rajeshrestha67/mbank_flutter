import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class TransactionHistroySuccessState<T> extends GlobalApiResponseState<T> {
  const TransactionHistroySuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}