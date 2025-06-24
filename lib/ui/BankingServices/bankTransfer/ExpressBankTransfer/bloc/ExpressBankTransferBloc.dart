import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/bloc/ExpressBankTransferState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/model/ExpressBankTrasnsferBankListResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/ExpressBankTransfer/repository/ExpressBankTransferRepository.dart';

import 'ExpressBankTransferEvent.dart';

class ExpressBankTransferBloc extends Bloc<ExpressBankTransferEvent, GlobalApiResponseState> {
  final ExpressBankTransferRepository expressBankTransferRepository;
  ExpressBankTransferBloc({required this.expressBankTransferRepository})
      : super(const InitialState()) {
    on<ExpressBankTransferBankListFetch>(bankList);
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
}