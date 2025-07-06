import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class InsuranceGenericPolicySuccessState<T> extends GlobalApiResponseState<T> {
  InsuranceGenericPolicySuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class InsurancePaymentSuccessState<T> extends GlobalApiResponseState<T> {
  InsurancePaymentSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}