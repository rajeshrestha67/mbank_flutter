import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/AccountValidationApiResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/InterBankTransferResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/IpsChargeResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/bloc/BankEvent.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/model/ChargeAndValidationPojo.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/repository/BankRepository.dart';

mixin ValidationBloc on Bloc<BankEvent, ApiResponseState> {}
mixin OtpRequestBloc on Bloc<BankEvent, ApiResponseState> {}
mixin BankTransferBloc on Bloc<BankEvent, ApiResponseState> {}

class BankBloc extends Bloc<BankEvent, ApiResponseState>
    with ValidationBloc, OtpRequestBloc, BankTransferBloc {
  final BankRepository repository;

  BankBloc({required this.repository}) : super(ApiResponseState.loading('')) {
    on<ValidateAndFetchIpsChargeEvent>(validateAndFetchIpsCharge);
    on<CheckOtpRequiredEvent>(checkOtpRequired);
    on<BankTransferEvent>(proceedToBankTransfer);
  }

  validateAndFetchIpsCharge(ValidateAndFetchIpsChargeEvent event,
      Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Validating Account..."));

    //validating account
    var params = {
      "destinationAccountNumber": event.accountValidationPojo.accountNumber,
      "destinationAccountName": event.accountValidationPojo.accountHolder,
      "destinationBankId": event.accountValidationPojo.bankId,
      "coop": event.accountValidationPojo.isCoop
    };

    try {
      bool isAccountValid = false;
      AppException exceptionOnValidation = AppException("");
      AccountValidationApiResponse? validationApiResponse;

      ApiResult<AccountValidationApiResponse> accountValidationApiResponse =
          await repository.validateAccount(params);
      accountValidationApiResponse.when(
        success: (AccountValidationApiResponse response) async {
          validationApiResponse = response;
          if (response.detail?.matchPercentage != null) {
            if (response.detail!.matchPercentage! > 90) {
              //fetchCharge(event, emitter, response);
              isAccountValid = true;
            }
          }
        },
        failure: (AppException exception) {
          exceptionOnValidation = exception;
          emitter(ApiResponseState.error(exception));
        },
      );

      if (!isAccountValid) {
        emitter(ApiResponseState.error(exceptionOnValidation));
        return;
      }

      var chargeParams = {
        "amount": event.chargePojo.amount,
        "destinationBankId": event.chargePojo.destinationBankId,
        "coop": event.chargePojo.coop
      };

      ApiResult<IpsChargeResponse> ipsChargeResponse =
          await repository.getIpsCharge(chargeParams);
      ipsChargeResponse.when(success: (IpsChargeResponse response) async {
        ChargeAndValidationPojo chargeAndValidationPojo =
            ChargeAndValidationPojo(validationApiResponse, response);
        emitter(ApiResponseState.completed(chargeAndValidationPojo));
      }, failure: (AppException exception) {
        emitter(ApiResponseState.error(exception));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  void checkOtpRequired(
      CheckOtpRequiredEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Checking otp"));
    var params = {
      "serviceInfoType": event.otpRequestPojo.serviceInfo,
      "associatedId": event.otpRequestPojo.associatedID,
      "amount": event.otpRequestPojo.amount,
      "coop": event.otpRequestPojo.isCoop
    };

    try {
      ApiResult<OtpRequestResponse> otpRequestResponse =
          await repository.isOtpRequired(params);
      otpRequestResponse.when(success: (OtpRequestResponse response) async {
        emitter(ApiResponseState.completed(response));
      }, failure: (AppException exception) {
        emitter(ApiResponseState.error(exception));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  void proceedToBankTransfer(
      BankTransferEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Processing bank transfer"));

    var bodyParams = {
      "account_number": event.bankTransferPojo.accountNumber,
      "amount": event.bankTransferPojo.amount,
      "charge": event.bankTransferPojo.charge,
      "destination_bank_id": event.bankTransferPojo.destinationBankId,
      "destination_bank_name": event.bankTransferPojo.destinationBankName,
      //"destination_branch_id": event.bankTransferPojo.destinationBranchId,
      //"destination_branch_name": event.bankTransferPojo.destinationBranchName,
      "destination_name": event.bankTransferPojo.destinationName,
      "destination_account_number":
          event.bankTransferPojo.destinationAccountNumber,
      "remarks": event.bankTransferPojo.remarks,
      "mPin": event.bankTransferPojo.mPin,
      "skipValidation": event.bankTransferPojo.skipValidation,
      "coop": event.bankTransferPojo.isCoop
    };
    try {
      ApiResult<InterBankTransferResponse> interBankTransferResponse =
          await repository.transfer(bodyParams);
      interBankTransferResponse.when(
          success: (InterBankTransferResponse response) async {
        emitter(ApiResponseState.completed(response));
      }, failure: (AppException exception) {
        emitter(ApiResponseState.error(exception));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
