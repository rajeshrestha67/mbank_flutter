import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/AccountValidationApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/IpsChargeResponse.dart';

class ChargeAndValidationPojo {
  AccountValidationApiResponse? validationResponse;
  IpsChargeResponse ipsChargeResponse;

  ChargeAndValidationPojo(this.validationResponse, this.ipsChargeResponse);
}
