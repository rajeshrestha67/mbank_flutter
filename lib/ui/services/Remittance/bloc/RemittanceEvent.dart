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
  RemittanceReceiveRemitRequest({
    required this.controlNumber,
    required this.uniqueIdentifier
  });
}