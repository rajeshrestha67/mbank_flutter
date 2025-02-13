class AccountValidationPojo {
  String accountNumber;
  String accountHolder;
  String bankId;
  bool isCoop;

  AccountValidationPojo(
      {required this.accountNumber,
      required this.accountHolder,
      required this.bankId,
      required this.isCoop});
}
