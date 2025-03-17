import 'package:mbank_app_flutter/ui/services/nea/model/pojo/NeaBillPaymentPojo.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/pojo/NeaDetailPojo.dart';

abstract class NeaEvent {}

class NeaFetchDetailsEvent extends NeaEvent {
  final NeaDetailPojo neaDetailPojo;

  NeaFetchDetailsEvent({required this.neaDetailPojo});
}

class NeaBillPaymentEvent extends NeaEvent {
  final NeaBillPaymentPojo neaBillPaymentPojo;

  NeaBillPaymentEvent({required this.neaBillPaymentPojo});
}
