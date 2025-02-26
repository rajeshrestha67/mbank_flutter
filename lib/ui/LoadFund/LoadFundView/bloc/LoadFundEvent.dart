abstract class LoadFundViewEvent {
  const LoadFundViewEvent();
}

class LoadFundViewEventDetailsFetch extends LoadFundViewEvent {}

class LoadFundConstructURLRequest extends LoadFundViewEvent{
  final String amount;
  final String remarks;
  final String accountNo;
  final String bankCode;
  final String paymentType;

  LoadFundConstructURLRequest({
    required this.amount,
    required this.remarks,
    required this.accountNo,
    required this.bankCode,
    required this.paymentType,
  });
}

