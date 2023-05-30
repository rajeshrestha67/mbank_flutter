
class DataFetchState<T> {}

class DataFetchInitial<T> extends DataFetchState<T> {}

class DataFetchLoading<T> extends DataFetchState<T> {}

class DataFetchLoaded<T> extends DataFetchState<T> {
  final T data;
  DataFetchLoaded(this.data);
}

class DataFetchError<T> extends DataFetchState<T> {
  final Object? error;
  DataFetchError(this.error);
}