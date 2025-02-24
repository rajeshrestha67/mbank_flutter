class QrEtellerPaymentPojo {
  final String merchantCode;
  final String accountNumber;
  final String amount;
  final String remarks;

  QrEtellerPaymentPojo(
      this.merchantCode, this.accountNumber, this.amount, this.remarks);
}
