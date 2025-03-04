abstract class KhanepaniViewEvent {
  const KhanepaniViewEvent();
}

class KhanepaniViewEventRequest extends KhanepaniViewEvent {
  final String customerCode;
  final String counter;
  final String monthId;
  KhanepaniViewEventRequest({required this.customerCode,required this.counter, required this.monthId});
}
