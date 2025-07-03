abstract class TvEvent {
  const TvEvent();
}
class FetchTvDetailsEvent extends TvEvent {
  final String username;
  final String customerId;
  final String serviceIdentifier;
  FetchTvDetailsEvent({required this.username, required this.customerId, required this.serviceIdentifier});
}