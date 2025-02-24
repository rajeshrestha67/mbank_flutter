abstract class LoadFundViewEvent {
  const LoadFundViewEvent();
}

class LoadFundViewEventDetailsRequest extends LoadFundViewEvent {}

class LoadFundViewEventChargeEventRequest extends LoadFundViewEvent {
  final String amount;
  final String id;

  LoadFundViewEventChargeEventRequest({
    required this.amount,
    required this.id,
  });
}