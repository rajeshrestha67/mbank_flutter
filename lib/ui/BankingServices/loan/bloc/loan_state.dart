import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class LoanDetailFetchSuccessState<T> extends GlobalApiResponseState<T> {
  const LoanDetailFetchSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FetchLoanStatementSuccessState<T> extends GlobalApiResponseState<T> {
  const FetchLoanStatementSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FetchLoanScheduleSuccessState<T> extends GlobalApiResponseState<T> {
  const FetchLoanScheduleSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FetchScheduledLoanDetailSuccessState<T> extends GlobalApiResponseState<T> {
  const FetchScheduledLoanDetailSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
