class ExpressNpsValidationDTORequestPojo {
  String? accountNumber;
  String? accountName;
  String? bankCode;
  String? isMobile;
  String? amount;

  ExpressNpsValidationDTORequestPojo({this.accountNumber, this.accountName, this.bankCode, this.isMobile, this.amount});

  Map<String, dynamic> toJson() =>
      {'accountNumber': accountNumber, 'accountName': accountName, 'bankCode': bankCode, 'isMobile': isMobile, 'amount': amount};
}

class ExpressNpsAmountType {
  int? amount;
  int? id;

  ExpressNpsAmountType({this.amount, this.id});

  Map<String, dynamic> toJson() => {'amount': amount, 'id': id};
}

class ExpressNpsPaymentDTORequestPojo {
  String? accountNumber;
  String? destinationAccountName;
  String? destinationAccountBankCode;
  String? destinationBankName;
  String? isDestinationMobile;
  String? destinationAccountNumber;
  String? amount;
  String? charge;
  String? remarks;

  ExpressNpsPaymentDTORequestPojo(
      {this.accountNumber,
      this.destinationAccountName,
      this.destinationAccountBankCode,
      this.destinationBankName,
      this.isDestinationMobile,
      this.destinationAccountNumber,
      this.amount,
      this.charge,
      this.remarks});

  Map<String, dynamic> toJson() => {
        'accountNumber': accountNumber,
        'destinationAccountName': destinationAccountName,
        'destinationAccountBankCode': destinationAccountBankCode,
        'destinationBankName': destinationBankName,
        'isDestinationMobile': isDestinationMobile,
        'destinationAccountNumber': destinationAccountNumber,
        'amount': amount,
        'charge': charge,
        'remarks': remarks
      };
}
