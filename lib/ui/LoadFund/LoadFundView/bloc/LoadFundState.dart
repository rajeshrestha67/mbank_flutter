import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

enum LoadFundStatus { loading, completed, error, initial }

abstract class LoadFundState<T> {
  final LoadFundStatus status;
  final String message;
  final AppException? exception;
  final T? data;

  const LoadFundState({
    required this.status,
    this.message = '',
    this.exception,
    this.data,
  });
}

class InitialState extends LoadFundState<void> {
  const InitialState() : super(status: LoadFundStatus.initial);
}

class ApiLoadingState<T> extends LoadFundState<T> {
  const ApiLoadingState({String message = 'Loading...'})
      : super(status: LoadFundStatus.loading, message: message);
}

class LoadFundDetailsApiSuccessState<T> extends LoadFundState<T> {
  const LoadFundDetailsApiSuccessState({
    T? data,
    String message = 'Successful.',
  }) : super(status: LoadFundStatus.completed, message: message, data: data);
}

class PaymentApiSuccessState<T> extends LoadFundState<T> {
  const PaymentApiSuccessState({
    T? data,
    String message = 'Payment successful.',
  }) : super(status: LoadFundStatus.completed, message: message, data: data);
}

class ApiErrorState extends LoadFundState<void> {
  ApiErrorState({AppException? exception})
      : super(
    status: LoadFundStatus.error,
    message: exception?.message ?? 'Error! Please try again.',
    exception: exception ?? AppException('Error! Please try again.'),
  );
}