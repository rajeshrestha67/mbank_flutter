class NeaBillPaymentPojo {
  String serviceIdentifier;
  String scno;
  String officeCode;
  String customerId;
  String customerName;
  String amount;
  Map<String, String> hashResponse;
  String accountNumber;
  String mPin;

  NeaBillPaymentPojo({
    required this.serviceIdentifier,
    required this.scno,
    required this.officeCode,
    required this.customerId,
    required this.customerName,
    required this.amount,
    required this.hashResponse,
    required this.accountNumber,
    required this.mPin,
  });
}
