class AccountValidationPojo {
  String destinationAccountNumber;
  String destinationAccountName;
  bool coop;
  String? destinationBankId;
  String? destinationBranchId;

  AccountValidationPojo(
    this.destinationAccountNumber,
    this.destinationAccountName,
    this.coop,
    this.destinationBankId,
    this.destinationBranchId,
  );
}
