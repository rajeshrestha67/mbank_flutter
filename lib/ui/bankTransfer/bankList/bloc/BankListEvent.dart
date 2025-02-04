abstract class BankListEvent {
  const BankListEvent();
}

class BankListFetch extends BankListEvent {
  final bool isCoop;

  BankListFetch({required this.isCoop});


}
