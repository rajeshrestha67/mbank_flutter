part of 'TransactionAnalyticsBloc.dart';

class TransactionAnalyticsState<T> extends GlobalApiResponseState<T> {
  TransactionAnalyticsState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}