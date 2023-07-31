

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferPayResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FundTransferValidationResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/FundTransferRepository.dart';
import 'package:mbank_app_flutter/ui/fundTransfer/bloc/FundTransferEvent.dart';

import '../../../network/apiResponse/RequestOtpResponse.dart';
import '../../../network/base/ApiResult.dart';
import '../../../support/exceptions/AppException.dart';

mixin ValidationBloc on Bloc<FundTransferEvent, ApiResponseState> {}
// mixin RequestOtpBloc on Bloc<FundTransferEvent, ApiResponseState> {}
mixin PaymentBloc on Bloc<FundTransferEvent, ApiResponseState> {}

class FundTransferBloc extends Bloc<FundTransferEvent, ApiResponseState>
  with ValidationBloc,PaymentBloc{
  final FundTransferRepository fundTransferRepository;

  FundTransferBloc({required this.fundTransferRepository})
      : super(ApiResponseState.loading("")) {
    on<FundTransferValidation>(isValidation);
    // on<RequestOtp>(otpRequest);
    on<FundTransferPayment>(pay);


  }

  isValidation(
      FundTransferValidation event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
    try {

      ApiResult<FundTransferValidationResponse> fundTransferValidationResponse =
      await fundTransferRepository.isValid(event.accountNumber,event.accountHolderName,event.bankId,event.branchId,);
      fundTransferValidationResponse.when(
          success: (FundTransferValidationResponse fundTransferValidationResponse) async {
            emitter(ApiResponseState.completed(fundTransferValidationResponse));
          }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }


  // otpRequest(
  //     RequestOtp event, Emitter<ApiResponseState> emitter) async {
  //   emitter(ApiResponseState.loading("loading..."));
  //   try {
  //
  //     ApiResult<RequestOtpResponse> requestOtpResponse =
  //     await fundTransferRepository.otpRequest();
  //     requestOtpResponse.when(
  //         success: (RequestOtpResponse fundTransferValidationResponse) async {
  //           emitter(ApiResponseState.completed(fundTransferValidationResponse));
  //         }, failure: (AppException ex) async {
  //       emitter(ApiResponseState.error(ex));
  //     });
  //   } on AppException catch (e) {
  //     emitter(ApiResponseState.error(e));
  //   }
  // }

  pay(
      FundTransferPayment event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
    try {
      var fundTransferParam = {
        'from_account_number': event.accountNumber,
        'to_account_number': event.targetAccountNumber,
        'bank_branch_id': event.branchId,
        'destinationAccountName': event.accountHolderName,
        'amount': event.amount,
        'mPin': event.mPin,
        'remarks': event.remarks,
        'otp': event.otpReceived,
        'skipValidation': true,
      };


      ApiResult<FundTransferPayResponse> fundTransferPayResponse =
      await fundTransferRepository.fundTransferPayment(fundTransferParam);
      fundTransferPayResponse.when(
          success: (FundTransferPayResponse fundTransferPayResponse) async {
            emitter(ApiResponseState.completed(fundTransferPayResponse));
          }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
