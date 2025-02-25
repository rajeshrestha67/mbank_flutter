import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/QrEtellerPaymentPojo.dart';

abstract class QrPaymentEvent extends Equatable {
  const QrPaymentEvent();
}

class QrETellerPaymentEvent extends QrPaymentEvent {
  final String mPin;
  final QrEtellerPaymentPojo qrETellerPaymentPojo;

  const QrETellerPaymentEvent(this.mPin, this.qrETellerPaymentPojo);

  @override
  List<Object?> get props => [mPin, qrETellerPaymentPojo];
}
