import 'package:equatable/equatable.dart';

abstract class TopUpEvent {
  const TopUpEvent();
}

class TopupRequest extends TopUpEvent {
  final String servicesIdentifier;
  final String amount;
  final String mobileNumber;
  final String mPin;
  final String accountNumber;

  TopupRequest({
    required this.servicesIdentifier,
    required this.amount,
    required this.mobileNumber,
    required this.accountNumber,
    required this.mPin,
  });
}
