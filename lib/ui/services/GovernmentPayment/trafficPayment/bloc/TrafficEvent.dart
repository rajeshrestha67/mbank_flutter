import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficPaymentPojo.dart';

abstract class TrafficEvent {
  const TrafficEvent();
}

class FetchTrafficDetailsEvent extends TrafficEvent {
  final String chitNumber;
  final String serviceIdentifier;
  final String fiscalYear;
  final String fiscalYearValue;
  final String provinceId;
  final String districtId;
  FetchTrafficDetailsEvent({required this.chitNumber,required this.serviceIdentifier, required this.fiscalYear, required this
      .fiscalYearValue, required this.provinceId, required this.districtId});
}
class FetchTrafficFiscalYearEvent extends TrafficEvent {
  final String serviceIdentifier;
  FetchTrafficFiscalYearEvent({required this.serviceIdentifier});
}
class RequestTrafficPaymentEvent extends TrafficEvent {
  final String serviceIdentifier;
  final String accountNo;
  final TrafficPaymentPojo trafficPaymentPojo;
  RequestTrafficPaymentEvent({required this.serviceIdentifier,required this.accountNo, required this.trafficPaymentPojo});
}