import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class BeneficiaryFetchSuccessState<T> extends GlobalApiResponseState<T> {
  BeneficiaryFetchSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}