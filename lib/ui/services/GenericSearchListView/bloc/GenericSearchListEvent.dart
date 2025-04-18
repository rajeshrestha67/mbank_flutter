abstract class GenericSearchListEvent {}

class GenericSelectCounterListFetchEvent extends GenericSearchListEvent {}
class NeaCounterListFetchEvent extends GenericSearchListEvent {}
class BrokerListFetchEvent extends GenericSearchListEvent{}
class DistrictListFetchEvent extends GenericSearchListEvent{}

class GenericSelectMonthListFetchEvent extends GenericSearchListEvent {}

class GenericListSearchEvent extends GenericSearchListEvent {
  final String searchText;
  GenericListSearchEvent({required this.searchText});
}