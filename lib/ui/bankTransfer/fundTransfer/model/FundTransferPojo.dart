class FundTransferPojo {
  final String accountNumber;
  final String targetAccountNumber;
  final String branchId;
  final String accountHolderName;
  final String amount;
  final String mPin;
  final String remarks;
  final String? otpReceived;

  FundTransferPojo(
    this.accountNumber,
    this.targetAccountNumber,
    this.branchId,
    this.accountHolderName,
    this.amount,
    this.mPin,
    this.remarks,
    this.otpReceived,
  );
}
