abstract class LoadFundBankListEvent {
  const LoadFundBankListEvent();
}

class LoadFundBankListFetch extends LoadFundBankListEvent {
  final String type;
  LoadFundBankListFetch({required this.type});
}

class LoadFundBankListSearch extends LoadFundBankListEvent {
  final String searchText;
  LoadFundBankListSearch({required this.searchText});
}