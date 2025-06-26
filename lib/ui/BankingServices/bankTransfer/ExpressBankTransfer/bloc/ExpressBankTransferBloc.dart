import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/npsValidation/NpsValidationResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/repository/ExpressBankTransferRepository.dart';

import 'ExpressBankTransferEvent.dart';

class ExpressBankTransferBloc extends Bloc<ExpressBankTransferEvent, GlobalApiResponseState> {
  final ExpressBankTransferRepository expressBankTransferRepository;
  ExpressBankTransferBloc({required this.expressBankTransferRepository})
      : super(const InitialState()) {
    on<ExpressBankTransferBankListFetch>(bankList);
    on<RequestExpressNpsValidations>(getExpressNpsValidations);
    on<RequestPaymentExpresBankTransferNps>(payExpresBankTransferNps);
  }
  bankList(ExpressBankTransferEvent event, Emitter<GlobalApiResponseState> emitter,) async {
    if (event is ExpressBankTransferBankListFetch) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<ExpressBankTrasnsferBankListResponse> apiResult = await expressBankTransferRepository.getExpressNpsBankList(null, null);
        apiResult.when(success: (ExpressBankTrasnsferBankListResponse response) async {
          emitter(ExpressBankTransferBankListApiSuccessState<ExpressBankTrasnsferBankListResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
  getExpressNpsValidations(ExpressBankTransferEvent event, Emitter<GlobalApiResponseState> emitter,) async {
    if (event is RequestExpressNpsValidations) {
      var header = {
        'Content-Type': 'application/json'
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<NpsValidationResponse> apiResult = await expressBankTransferRepository.getExpressBankTransferNpsValidation(null, header,
            event.npsValidationDTORequestPojo);
        apiResult.when(success: (NpsValidationResponse response) async {
          emitter(ExpressBankTransferValidationApiSuccessState<NpsValidationResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
  payExpresBankTransferNps(ExpressBankTransferEvent event, Emitter<GlobalApiResponseState> emitter,) async {
    if (event is RequestPaymentExpresBankTransferNps) {
      var param = {
        'otp' : event.otp,
      };
      var header = {
        'Content-Type': 'application/json'
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<DefaultResponse> apiResult = await expressBankTransferRepository.payExpressBankTransferNps(param, header,event
            .npsPaymentDTOPojo);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(ExpressBankTransferPaymentApiSuccessState<DefaultResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}