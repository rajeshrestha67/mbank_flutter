import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/Repository/LoadWalletViewRepository'
    '.dart';

class LoadWalletViewBloc extends Bloc<LoadWalletViewEvent,
    ApiResponseState> {
  final LoadWalletRespository loadWalletRespository;

  LoadWalletViewBloc({required this.loadWalletRespository})
      : super(ApiResponseState.loading("")) {
    on<FetchLoadWalletEvent>(fetchLoadWalletLists);
  }
  void fetchLoadWalletLists(
      FetchLoadWalletEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Loading Fetching Events"));
    try {
      ApiResult<LoadWalletResponse> apiResult =
      await loadWalletRespository.fetchLoadWalletDetails();
      apiResult.when(success: (LoadWalletResponse loadwalletResponse) async {
        emitter(ApiResponseState.completed(loadwalletResponse));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}