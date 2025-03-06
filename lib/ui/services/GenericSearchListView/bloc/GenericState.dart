enum GenericApiStatus {
  loading,
  completed,
  error,
}

class GenericApiResponse<T> {
  final GenericApiStatus status;
  final String message;
  final T? data;
  final Exception? exception;

  const GenericApiResponse({
    required this.status,
    this.message = '',
    this.data,
    this.exception,
  });

  const factory GenericApiResponse.loading() = _LoadingState<T>;
  const factory GenericApiResponse.error({Exception? exception}) = _ErrorState<T>;
}

class _LoadingState<T> extends GenericApiResponse<T> {
  const _LoadingState() : super(status: GenericApiStatus.loading);
}

class _ErrorState<T> extends GenericApiResponse<T> {
  const _ErrorState({Exception? exception})
      : super(status: GenericApiStatus.error, exception: exception);
}

class GenericListSuccessState<T> extends GenericApiResponse<List<T>> {
  const GenericListSuccessState({
    List<T>? data,
    String message = '',
  }) : super(status: GenericApiStatus.completed, message: message, data: data);
}