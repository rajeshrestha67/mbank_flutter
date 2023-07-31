

abstract class FundTransferEvent{

  const FundTransferEvent();

 }


 class FundTransferValidation extends FundTransferEvent{
  final String accountNumber;
  final String accountHolderName;
  final int bankId;
  final int branchId;


  FundTransferValidation(this.accountNumber, this.accountHolderName, this.bankId, this.branchId);

  @override
  List<Object?> get props => [];
}


class RequestOtp extends FundTransferEvent{
 final String serviceInfo;
 final int associatedId;
 final int amount;
 RequestOtp(this.serviceInfo, this.associatedId, this.amount);

 @override
 List<Object?> get props => [];


}


class FundTransferPayment extends FundTransferEvent{
 final String accountNumber;
 final String targetAccountNumber;
 final int branchId;
 final String accountHolderName;
 final String amount;
 final String mPin;
 final String remarks;
 final String otpReceived;

 FundTransferPayment(this.accountNumber, this.targetAccountNumber, this.branchId, this.accountHolderName, this.amount, this.mPin, this.remarks, this.otpReceived);
  @override
   List<Object?> get props=>[];
 }