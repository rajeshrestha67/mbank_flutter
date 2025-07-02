import 'package:mbank_app_flutter/ui/services/Internet/model/InternetPojo.dart';

abstract class InternetEvent {
  const InternetEvent();
}
class FetchInternetPackagesEvent extends InternetEvent {
  final String username;
  final String customerId;
  final String serviceIdentifier;
  FetchInternetPackagesEvent({required this.username, required this.customerId, required this.serviceIdentifier});
}
class FetchInternetGeneralPackagesEvent extends InternetEvent {
  final String username;
  final String customerId;
  final String serviceIdentifier;
  FetchInternetGeneralPackagesEvent({required this.username, required this.customerId, required this.serviceIdentifier});
}
class FetchDishHomeInternetPackagesEvent extends InternetEvent {
  final String username;
  final String customerId;
  final String serviceIdentifier;
  FetchDishHomeInternetPackagesEvent({required this.username, required this.customerId, required this.serviceIdentifier});
}
class RequestInternetPaymentEvent extends InternetEvent {
  final String serviceIdentifier;
  final String username;
  final String customerId;
  final String amount;
  final String accountNumber;
  final String mPin;
  final InternetPojo internetGenericPojo;
  RequestInternetPaymentEvent({
    required this.serviceIdentifier,
    required this.username,
    required this.customerId,
    required this.amount,
    required this.accountNumber,
    required this.mPin,
    required this.internetGenericPojo
  });
}
class FetchCgNetDetailsEvent extends InternetEvent {
  final String userId;
  FetchCgNetDetailsEvent({required this.userId});
}