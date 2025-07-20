import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/interBankTransfer/model/OtpRequestPojo.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/OtpRequestPojo.dart';
import 'package:mbank_app_flutter/ui/qrScan/pojo/QrPayload.dart';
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
class qPayMerchantPaymentEvent extends QrPaymentEvent {
  final String mPin;
  final QrEtellerPaymentPojo qrETellerPaymentPojo;

  const qPayMerchantPaymentEvent(this.mPin, this.qrETellerPaymentPojo);

  @override
  List<Object?> get props => [mPin, qrETellerPaymentPojo];
}

class QrPaymentDetailsFetchEvent extends QrPaymentEvent {
  String qrPayload;

  QrPaymentDetailsFetchEvent(this.qrPayload);

  @override
  List<Object?> get props => [qrPayload];
}

class CheckOtpRequiredEvent extends QrPaymentEvent {
  final OtpRequestPojo otpRequestPojo;

  const CheckOtpRequiredEvent({required this.otpRequestPojo});

  @override
  List<Object?> get props => [otpRequestPojo];
}