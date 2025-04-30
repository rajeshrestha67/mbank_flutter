abstract class CableCarEvent {
  const CableCarEvent();
}

class FetechCableCarDetailEvent extends CableCarEvent {
  String serviceIdentifier;
  FetechCableCarDetailEvent({required this.serviceIdentifier});
}