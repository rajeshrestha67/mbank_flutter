abstract class KhanepaniPaymentViewEvent {
  const KhanepaniPaymentViewEvent();
}

class KhanepaniPaymentViewEventRequest extends KhanepaniPaymentViewEvent {
  final String amount;
  final String counter;
  final String customerCode;
  final String accountNumber;
  final String mPin;
  KhanepaniPaymentViewEventRequest({required this.customerCode,required this.counter, required this.amount, required this.mPin,
  required this.accountNumber});
}