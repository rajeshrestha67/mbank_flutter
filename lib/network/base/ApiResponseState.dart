enum Status { loading, completed, error, initial }

class ApiResponseState<T> {
  Status status;
  T? data;
  String message = "";

  ApiResponseState.loading(this.message) : status = Status.loading;

  ApiResponseState.completed(this.data) : status = Status.completed;

  ApiResponseState.error(this.message) : status = Status.error;

  @override
  String toString() {
    return "Status : $status \n Message : $message \n Data : $data";
  }
}
