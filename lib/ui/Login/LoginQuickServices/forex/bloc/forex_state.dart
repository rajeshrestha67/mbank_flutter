part of 'forex_bloc.dart';


class ForexApiSuccessState<T> extends GlobalApiResponseState<T> {
  ForexApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}