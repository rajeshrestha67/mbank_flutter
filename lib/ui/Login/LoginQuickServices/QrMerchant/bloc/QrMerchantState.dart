import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class QrMerchantState<T> extends GlobalApiResponseState<T> {
  QrMerchantState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}