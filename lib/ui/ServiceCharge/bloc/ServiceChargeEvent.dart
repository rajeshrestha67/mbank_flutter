abstract class ServiceChargeEvent {
  const ServiceChargeEvent();
}
class ServiceChargeEventRequest extends ServiceChargeEvent {
  final String amount;
  final String id;
  final String serviceType;

  ServiceChargeEventRequest({
    required this.amount,
    required this.id,
    required this.serviceType
  });
}