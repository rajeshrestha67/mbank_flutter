abstract class AmountLimitEvent{
  const AmountLimitEvent();

}

class AmountLimitRequest extends AmountLimitEvent{
  final String profileTypes;
  final String accountNumber;

  AmountLimitRequest(this.profileTypes,this.accountNumber);
  List<Object?> get props=>[];
}