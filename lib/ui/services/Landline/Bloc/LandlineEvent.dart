abstract class LandlineTopUpEvent {
  const LandlineTopUpEvent();
}

class LandlineTopupRequest extends LandlineTopUpEvent {
  final String servicesIdentifier;
  final String amount;
  final String mobileNumber;
  final String mPin;
  final String accountNumber;

  LandlineTopupRequest({
    required this.servicesIdentifier,
    required this.amount,
    required this.mobileNumber,
    required this.accountNumber,
    required this.mPin,
  });
}