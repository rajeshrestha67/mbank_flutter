import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/AccountValidationPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/BankTransferPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/IpsChargePojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/OtpRequestPojo.dart';

abstract class BankEvent extends Equatable {
  const BankEvent();
}

class ValidateAndFetchIpsChargeEvent extends BankEvent {
  final AccountValidationPojo accountValidationPojo;
  final IpsChargePojo chargePojo;

  const ValidateAndFetchIpsChargeEvent({
    required this.accountValidationPojo,
    required this.chargePojo,
  });

  @override
  List<Object> get props => [accountValidationPojo, chargePojo];
}


class CheckOtpRequiredEvent extends BankEvent {
  final OtpRequestPojo otpRequestPojo;

  const CheckOtpRequiredEvent({required this.otpRequestPojo});

  @override
  List<Object?> get props => [otpRequestPojo];
}

class BankTransferEvent extends BankEvent {
  final BankTransferPojo bankTransferPojo;

  const BankTransferEvent({required this.bankTransferPojo});

  @override
  List<Object?> get props => [bankTransferPojo];
}
