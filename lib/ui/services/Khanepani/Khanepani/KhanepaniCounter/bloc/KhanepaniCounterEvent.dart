abstract class KhanepaniCounterListEvent {
  const KhanepaniCounterListEvent();
}

class KhanepaniCounterListFetch extends KhanepaniCounterListEvent {}

class KhanepaniCounterListSearch extends KhanepaniCounterListEvent {
  final String searchText;
  KhanepaniCounterListSearch({required this.searchText});
}