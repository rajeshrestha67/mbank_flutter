import 'package:mbank_app_flutter/ui/services/Insurance/model/InsurancePojo.dart';

abstract class InsuranceEvent {
  const InsuranceEvent();
}
class FetchInsurancePolicyEvent extends InsuranceEvent {
  final String username;
  final String dob;
  final String serviceIdentifier;
  FetchInsurancePolicyEvent({required this.username, required this.dob, required this.serviceIdentifier});
}
class RequestInsurancePaymentEvent extends InsuranceEvent {
  final String serviceIdentifier;
  final String username;
  final String dob;
  final String amount;
  final String accountNumber;
  final String mPin;
  final InsurancePojo insurancePojo;
  RequestInsurancePaymentEvent({
    required this.serviceIdentifier,
    required this.username,
    required this.dob,
    required this.amount,
    required this.accountNumber,
    required this.mPin,
    required this.insurancePojo
  });
}