abstract class RemittanceEvent {
  const RemittanceEvent();
}

class FetechRemittanceServiceProvider extends RemittanceEvent {}

class ImeRemittanceReceiveRemitRequest extends RemittanceEvent {
  String controlNumber;

  ImeRemittanceReceiveRemitRequest({
    required this.controlNumber,
  });
}

class RemittanceReceiveRemitRequest extends RemittanceEvent {
  String controlNumber;
  String uniqueIdentifier;

  RemittanceReceiveRemitRequest({required this.controlNumber, required this.uniqueIdentifier});
}

class GenericRemittanceIdTypeRequest extends RemittanceEvent {}

class GenericRemittanceOccupationRequest extends RemittanceEvent {}

class GenericRemittancePaymentRequest extends RemittanceEvent {
  String mPin;
  String payoutAccountNumber;
  String receiverName;
  String senderName;
  String amount;
  String agentSessionId;
  String payTokenId;
  String refNo;
  String beneficiaryIDType;
  String beneficiaryIDNumber;
  String beneficiaryMobileNo;
  String wardNo;
  String address;
  String district;
  String beneficiaryOccupation;
  String beneficiaryDOB;
  String remarks;
  String uniqueIdentifier;

  GenericRemittancePaymentRequest({
    required this.mPin,
    required this.payoutAccountNumber,
    required this.receiverName,
    required this.senderName,
    required this.amount,
    required this.agentSessionId,
    required this.payTokenId,
    required this.refNo,
    required this.beneficiaryIDType,
    required this.beneficiaryIDNumber,
    required this.beneficiaryMobileNo,
    required this.wardNo,
    required this.address,
    required this.district,
    required this.beneficiaryOccupation,
    required this.beneficiaryDOB,
    required this.remarks,
    required this.uniqueIdentifier,
  });
}