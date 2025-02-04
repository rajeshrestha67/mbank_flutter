import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/bloc/BankListEvent.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/bankList/repository/BankListRepository.dart';

class BankListBloc extends Bloc<BankListEvent, ApiResponseState> {
  final BankListRepository bankListRepository;

  BankListBloc({required this.bankListRepository})
      : super(ApiResponseState.loading('')) {
    on<BankListFetch>(fetchBankList);
  }

  fetchBankList(BankListFetch event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(''));
    var params = {"coop": event.isCoop.toString()};

    try {
      ApiResult<BankListApiResponse> response =
          await bankListRepository.getBankList(params);
      response.when(
        success: (BankListApiResponse response) async {
          emitter(ApiResponseState.completed(BankListApiResponse));
        },
        failure: (AppException ex) async {
          emitter(ApiResponseState.error(ex));
        },
      );
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
