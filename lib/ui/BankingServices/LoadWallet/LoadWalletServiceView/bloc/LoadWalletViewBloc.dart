import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/Model/LoadWalletResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/LoadWalletViewState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadWallet/LoadWalletServiceView/bloc/Repository/LoadWalletViewRepository'
    '.dart';

class LoadWalletViewBloc extends Bloc<LoadWalletViewEvent, GlobalApiResponseState> {
  final LoadWalletRespository loadWalletRespository;

  LoadWalletViewBloc({required this.loadWalletRespository}) : super(const InitialState()) {
    on<FetchLoadWalletEvent>(fetchWalletLists);
  }

  void fetchWalletLists(FetchLoadWalletEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      ApiResult<LoadWalletResponse> apiResult = await loadWalletRespository.fetchLoadWalletDetails();
      apiResult.when(success: (LoadWalletResponse loadWalletResponse) async {
        emitter(FetchWalletListApiSuccessState(data: loadWalletResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (e) {
      emitter(ApiErrorState(exception: e));
    }
  }
}
