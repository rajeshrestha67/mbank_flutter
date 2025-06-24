import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class LoanDetailFetchSuccessState<T> extends GlobalApiResponseState<T> {
  const LoanDetailFetchSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
