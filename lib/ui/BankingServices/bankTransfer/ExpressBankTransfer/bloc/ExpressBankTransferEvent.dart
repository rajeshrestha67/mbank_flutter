import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressNpsValidationDTORequestPojo.dart';

abstract class ExpressBankTransferEvent {
  const ExpressBankTransferEvent();
}

class ExpressBankTransferBankListFetch extends ExpressBankTransferEvent {
  ExpressBankTransferBankListFetch();
}

class RequestExpressNpsValidations extends ExpressBankTransferEvent {
  ExpressNpsValidationDTORequestPojo? npsValidationDTORequestPojo;
  RequestExpressNpsValidations({required this.npsValidationDTORequestPojo});
}

class RequestPaymentExpresBankTransferNps extends ExpressBankTransferEvent {
  String otp;
  ExpressNpsPaymentDTORequestPojo? npsPaymentDTOPojo;
  RequestPaymentExpresBankTransferNps({required this.otp,required this.npsPaymentDTOPojo});
}