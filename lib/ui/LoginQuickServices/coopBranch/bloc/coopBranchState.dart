import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class CoopBranchFetchSuccessState<T> extends GlobalApiResponseState<T> {
  CoopBranchFetchSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
