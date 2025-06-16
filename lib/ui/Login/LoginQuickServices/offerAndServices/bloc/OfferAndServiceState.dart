import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class OfferAndServiceState<T> extends GlobalApiResponseState<T> {
  OfferAndServiceState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}