import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarRequestPojo.dart';

abstract class CableCarEvent {
  const CableCarEvent();
}

class FetechCableCarDetailEvent extends CableCarEvent {
  String serviceIdentifier;
  FetechCableCarDetailEvent({required this.serviceIdentifier});
}

class RequestCableCarPayment extends CableCarEvent {
  String accountNumber;
  String serviceIdentifier;
  String mPin;
  CableCarRequestPojo? cableCarRequestPojo;
  RequestCableCarPayment({required this.accountNumber, required this.serviceIdentifier, required this.mPin, required this.cableCarRequestPojo});
}