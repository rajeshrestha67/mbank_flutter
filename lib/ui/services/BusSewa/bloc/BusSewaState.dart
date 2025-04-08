import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';

class BusSewaLocationApiSuccessState<T> extends GlobalApiResponseState<T> {
  const BusSewaLocationApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}

class BusSewaTripsApiSuccessState<T> extends GlobalApiResponseState<T> {
  const BusSewaTripsApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class BusSewaSeatBookingApiSuccessState<T> extends GlobalApiResponseState<T> {
  const BusSewaSeatBookingApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}
class BusSewapaymentApiSuccessState<T> extends GlobalApiResponseState<T> {
  const BusSewapaymentApiSuccessState({
    T? data,
    String message = '',
  }) : super(status: GlobalApiStatus.completed, message: message, data: data);
}