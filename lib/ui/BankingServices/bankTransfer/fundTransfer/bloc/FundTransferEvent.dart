import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/model/AccountValidationPojo.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/OtpRequestPojo.dart';

abstract class FundTransferEvent extends Equatable {
  const FundTransferEvent();
}

class FundTransferValidation extends FundTransferEvent {
  final AccountValidationPojo accountValidationPojo;

  const FundTransferValidation({required this.accountValidationPojo});

  @override
  List<Object?> get props => [accountValidationPojo];
}

class FundTransferOtpRequestEvent extends FundTransferEvent {
  OtpRequestPojo otpRequestPojo;

  FundTransferOtpRequestEvent(this.otpRequestPojo);

  @override
  List<Object?> get props => [otpRequestPojo];
}

class FundTransferPayment extends FundTransferEvent {
  final String accountNumber;
  final String targetAccountNumber;
  final String branchId;
  final String accountHolderName;
  final String amount;
  final String mPin;
  final String remarks;
  final String? otpReceived;

  FundTransferPayment(
      this.accountNumber, this.targetAccountNumber, this.branchId, this.accountHolderName, this.amount, this.mPin, this.remarks, this.otpReceived);

  @override
  List<Object?> get props => [];
}
