
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class FetchBankBannerSuccessState<T> extends GlobalApiResponseState<T> {
  FetchBankBannerSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FetchFooterBannerSuccessState<T> extends GlobalApiResponseState<T> {
  FetchFooterBannerSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}