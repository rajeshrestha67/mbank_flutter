abstract class GenericSearchListEvent {}

class GenericListSearchEvent extends GenericSearchListEvent {
  final String searchText;
  GenericListSearchEvent({required this.searchText});
}
class GenericSelectCounterListFetchEvent extends GenericSearchListEvent {}
class NeaCounterListFetchEvent extends GenericSearchListEvent {}
class BrokerListFetchEvent extends GenericSearchListEvent{}
class DistrictListFetchEvent extends GenericSearchListEvent{}
class GenericSelectMonthListFetchEvent extends GenericSearchListEvent {}
class GovernmentProvinceListFetchEvent extends GenericSearchListEvent{
  final serviceIdentifier;
  GovernmentProvinceListFetchEvent({required this.serviceIdentifier});
}
class InterneGenericPackagesFetchEvent extends GenericSearchListEvent {}
class TrafficDistrictListFetchEvent extends GenericSearchListEvent{
  final provinceId;
  TrafficDistrictListFetchEvent({required this.provinceId});
}
class KuklCounterFetchEvent extends GenericSearchListEvent{}