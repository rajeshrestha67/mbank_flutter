class QrEtellerPaymentPojo {
  final String merchantCode;
  final String accountNumber;
  final String amount;
  final String remarks;
  String otp;

  QrEtellerPaymentPojo(
    this.merchantCode,
    this.accountNumber,
    this.amount,
    this.remarks,
    this.otp,
  );
}
