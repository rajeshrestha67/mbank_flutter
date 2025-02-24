import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/QrEtellerPaymentPojo.dart';

abstract class QrPaymentEvent extends Equatable {
  const QrPaymentEvent();
}

class QrEtellerPaymentEvent extends QrPaymentEvent {
  final String mPin;
  final QrEtellerPaymentPojo qrEtellerPaymentPojo;

  const QrEtellerPaymentEvent(this.mPin, this.qrEtellerPaymentPojo);

  @override
  List<Object?> get props => [mPin, qrEtellerPaymentPojo];
}
