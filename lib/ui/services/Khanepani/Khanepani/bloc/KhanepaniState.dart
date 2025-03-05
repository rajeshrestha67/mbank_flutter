import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class KhanepaniBillApiSuccessState<T> extends GlobalApiResponseState<T> {
  const KhanepaniBillApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}