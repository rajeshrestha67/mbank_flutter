import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/AccountValidationPojo.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/BankTransferPojo.dart';

abstract class BankEvent {
  const BankEvent();
}

class AccountValidationEvent extends BankEvent {
  final AccountValidationPojo accountValidationPojo;

  AccountValidationEvent({required this.accountValidationPojo});
}

class BankTransferEvent extends BankEvent {
  final BankTransferPojo bankTransferPojo;

  BankTransferEvent({required this.bankTransferPojo});
}
