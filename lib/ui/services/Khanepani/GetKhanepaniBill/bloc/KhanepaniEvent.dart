import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/KuklPojo.dart';

abstract class KhanepaniViewEvent {
  const KhanepaniViewEvent();
}

class KhanepaniViewEventRequest extends KhanepaniViewEvent {
  final String customerCode;
  final String counter;
  final String monthId;
  KhanepaniViewEventRequest({required this.customerCode,required this.counter, required this.monthId});
}
class KuklInquiryEventRequest extends KhanepaniViewEvent {
  final KuklPojo kuklPojo;
  KuklInquiryEventRequest({required this.kuklPojo});
}
class KuklPaymentRequest extends KhanepaniViewEvent {
  final String mPin;
  final String accountNo;
  final String type;
  final String amount;
  final String counter;
  Map<String, String>? sessionInfo;
  final String customerType;
  final String customercode;
  KuklPaymentRequest({
    required this.mPin,
    required this.accountNo,
    required this.type,
    required this.amount,
    required this.counter,
    required this.sessionInfo,
    required this.customerType,
    required this.customercode,
  });
}