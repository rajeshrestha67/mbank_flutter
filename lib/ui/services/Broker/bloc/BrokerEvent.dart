abstract class BrokerViewEvent {
  const BrokerViewEvent();
}

class BrokerViewEventRequest extends BrokerViewEvent {
  final String accountNumber;
  final String amount;
  final String charge;
  final String brokerCode;
  final String clientName;
  final String clientId;
  final String mobileNumber;
  final String remarks;
  final String mPin;

  BrokerViewEventRequest(
      {required this.brokerCode,
      required this.clientName,
      required this.clientId,
      required this.mobileNumber,
      required this.remarks,
      required this.accountNumber,
      required this.amount,
      required this.charge,
      required this.mPin});
}
class BrokerServiceChargeEventRequest extends BrokerViewEvent {
  final String amount;
  final String code;
  final bool showLoading;

  BrokerServiceChargeEventRequest({
    required this.amount,
    required this.code,
    required this.showLoading
  });
}