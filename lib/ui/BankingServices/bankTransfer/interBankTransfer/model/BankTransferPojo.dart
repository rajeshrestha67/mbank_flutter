class BankTransferPojo {
  String accountNumber;
  String amount;
  String charge;
  String destinationBankId;
  String destinationBankName;
  // String destinationBranchId;
  // String destinationBranchName;
  String destinationName;
  String destinationAccountNumber;
  String remarks;
  String mPin;
  String otp;
  bool skipValidation;
  bool isCoop;

  BankTransferPojo({
    required this.accountNumber,
    required this.amount,
    required this.charge,
    required this.destinationBankId,
    required this.destinationBankName,
    //required this.destinationBranchId,
    //required this.destinationBranchName,
    required this.destinationName,
    required this.destinationAccountNumber,
    required this.remarks,
    required this.mPin,
    required this.otp,
    required this.skipValidation,
    required this.isCoop,
  });
}
