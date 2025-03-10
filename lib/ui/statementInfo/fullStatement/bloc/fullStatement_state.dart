import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class FullStatementSuccessState<T> extends GlobalApiResponseState<T> {
  FullStatementSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}