import 'package:mbank_app_flutter/network/apiResponse/CategoryResponse.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDetails/TrafficBillDetails.dart';

class TrafficPaymentPojo{
  Services? service;
  String? fiscalYearValue;
  String? fiscalYear;
  String? province;
  String? district;
  String? chitNumber;
  TrafficBillDetails? trafficBillDetails;
  Map<String, String>? hashResponse;

  TrafficPaymentPojo({
    this.service,
    this.fiscalYearValue,
    this.fiscalYear,
    this.province,
    this.district,
    this.chitNumber,
    this.trafficBillDetails,
    this.hashResponse,
  });
}