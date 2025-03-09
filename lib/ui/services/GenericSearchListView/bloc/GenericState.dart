import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

enum GenericApiStatus {
  loading,
  completed,
  error,
}

class GenericApiResponse<T> {
  final GenericApiStatus status;
  final String message;
  final T? data;
  final AppException? exception;

  const GenericApiResponse({
    required this.status,
    this.message = '',
    this.data,
    this.exception,
  });

  const factory GenericApiResponse.loading() = _LoadingState<T>;
  const factory GenericApiResponse.error({AppException? exception}) = _ErrorState<T>;
}

class _LoadingState<T> extends GenericApiResponse<T> {
  const _LoadingState() : super(status: GenericApiStatus.loading);
}

class _ErrorState<T> extends GenericApiResponse<T> {
  const _ErrorState({AppException? exception})
      : super(status: GenericApiStatus.error, exception: exception);
}

class GenericListSuccessState<T> extends GenericApiResponse<List<T>> {
  const GenericListSuccessState({
    List<T>? data,
    String message = '',
  }) : super(status: GenericApiStatus.completed, message: message, data: data);
}