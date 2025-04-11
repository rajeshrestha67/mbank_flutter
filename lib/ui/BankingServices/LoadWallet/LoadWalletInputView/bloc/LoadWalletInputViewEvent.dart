abstract class LoadWalletInputViewEvent {
  const LoadWalletInputViewEvent();
}

class LoadWalletInputValidationRequest extends LoadWalletInputViewEvent {

  final String walletNumber;
  final String amount;
  final String walletId;
  final String remarks;

  LoadWalletInputValidationRequest({

    required this.walletNumber,
    required this.amount,
    required this.walletId,
    required this.remarks,
  });
}
class LoadWalletInputPaymentRequest extends LoadWalletInputViewEvent {
  final String accountNumber;
  final String walletNumber;
  final String amount;
  final String walletId;
  final String remarks;
  final String validationIdentifier;

  LoadWalletInputPaymentRequest({
    required this.accountNumber,
    required this.walletNumber,
    required this.amount,
    required this.walletId,
    required this.remarks,
    required this.validationIdentifier,
  });
}