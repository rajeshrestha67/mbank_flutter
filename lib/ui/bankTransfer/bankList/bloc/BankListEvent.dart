abstract class BankListEvent {
  const BankListEvent();
}

class BankListFetch extends BankListEvent {
  final bool isCoop;
  BankListFetch({required this.isCoop});
}

class BankListSearch extends BankListEvent {
  final String searchText;
  BankListSearch({required this.searchText});
}
