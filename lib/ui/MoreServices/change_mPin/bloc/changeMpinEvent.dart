abstract class ChangeMpinEvent {
  const ChangeMpinEvent();
}
class ChangeMpinEventRequest extends ChangeMpinEvent {
  Map<String, String>? params;
  ChangeMpinEventRequest({
    required this.params,
  });
}