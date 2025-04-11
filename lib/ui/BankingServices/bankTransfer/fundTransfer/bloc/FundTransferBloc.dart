import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferPayResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferValidationResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/FundTransferRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/fundTransfer/bloc/FundTransferState.dart';

import 'FundTransferEvent.dart';

class FundTransferBloc extends Bloc<FundTransferEvent, GlobalApiResponseState> {
  final FundTransferRepository fundTransferRepository;

  FundTransferBloc({required this.fundTransferRepository}) : super(const InitialState()) {
    on<FundTransferValidation>(validateAccount);
    on<FundTransferOtpRequestEvent>(checkOtpRequired);
    on<FundTransferPayment>(fundTransfer);
  }

  validateAccount(FundTransferEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FundTransferValidation) {
      emitter(const ApiLoadingState());
      try {
        var params = {
          'destinationAccountNumber': event.accountValidationPojo.destinationAccountNumber,
          'destinationAccountName': event.accountValidationPojo.destinationAccountName,
          'coop': event.accountValidationPojo.coop,
        };

        if (event.accountValidationPojo.destinationBankId != null) {
          params['destinationBankId'] = event.accountValidationPojo.destinationBankId ?? "";
        }
        if (event.accountValidationPojo.destinationBranchId != null) {
          params['destinationBranchId'] = event.accountValidationPojo.destinationBranchId ?? "";
        }

        ApiResult<FundTransferValidationResponse> fundTransferValidationResponse = await fundTransferRepository.isValid(params);
        fundTransferValidationResponse.when(success: (FundTransferValidationResponse fundTransferValidationResponse) async {
          emitter(AccountValidationSuccessState<FundTransferValidationResponse>(data: fundTransferValidationResponse));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  checkOtpRequired(FundTransferEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FundTransferOtpRequestEvent) {
      emitter(const ApiLoadingState());
      var params = {
        "serviceInfoType": event.otpRequestPojo.serviceInfo,
        "associatedId": event.otpRequestPojo.associatedID,
        "amount": event.otpRequestPojo.amount,
        "coop": event.otpRequestPojo.isCoop
      };

      try {
        ApiResult<OtpRequestResponse> otpRequestResponse = await fundTransferRepository.isOtpRequired(params);
        otpRequestResponse.when(success: (OtpRequestResponse response) async {
          emitter(OtpCheckSuccessState<OtpRequestResponse>(data: response));
        }, failure: (AppException e) {
          emitter(ApiErrorState(exception: e));
        });
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }

  fundTransfer(FundTransferEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FundTransferPayment) {
      emitter(const ApiLoadingState());
      try {
        var fundTransferParam = {
          'from_account_number': event.accountNumber,
          'to_account_number': event.targetAccountNumber,
          'bank_branch_id': event.branchId,
          'destinationAccountName': event.accountHolderName,
          'amount': event.amount,
          'mPin': event.mPin,
          'remarks': event.remarks,
          'skipValidation': true,
        };
        if (event.otpReceived != null && event.otpReceived!.isNotEmpty) {
          fundTransferParam['otp'] = event.otpReceived ?? "";
        }

        ApiResult<FundTransferPayResponse> fundTransferPayResponse = await fundTransferRepository.fundTransferPayment(fundTransferParam);
        fundTransferPayResponse.when(success: (FundTransferPayResponse fundTransferPayResponse) async {
          emitter(FundTransferPaymentSuccessState<FundTransferPayResponse>(data: fundTransferPayResponse));
        }, failure: (AppException e) async {
          emitter(ApiErrorState(exception: e));
        });
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}
