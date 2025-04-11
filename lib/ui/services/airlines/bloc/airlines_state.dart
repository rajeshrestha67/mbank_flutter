import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class AirlinesNationalityApiSuccessState<T> extends GlobalApiResponseState<T> {
  AirlinesNationalityApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class AirlinesLocationApiSuccessState<T> extends GlobalApiResponseState<T> {
  AirlinesLocationApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FlightAvailabilityApiSuccessState<T> extends GlobalApiResponseState<T> {
  FlightAvailabilityApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FlightReserveApiSuccessState<T> extends GlobalApiResponseState<T> {
  FlightReserveApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class FlightBookApiSuccessState<T> extends GlobalApiResponseState<T> {
  FlightBookApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
