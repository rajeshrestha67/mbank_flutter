import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListDetails'
    '.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/Model/LoadFundBankListResponse'
    '.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/bloc/LoadFundBankListEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/bloc/LoadFundBankListState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundBankListView/bloc/Repository'
    '/LoadFundBankListRepository.dart';

class LoadFundBankListBloc extends Bloc<LoadFundBankListEvent, GlobalApiResponseState> {
  final LoadFundBankListRepository loadFundBankListRepository;
  List<LoadFundBankListDetails> _allBanks = []; // Store all banks

  LoadFundBankListBloc({required this.loadFundBankListRepository})
      : super(const InitialState()) {
    on<LoadFundBankListFetch>(fetchBankList);

    on<LoadFundBankListSearch>(filterBank);
  }

  filterBank(LoadFundBankListSearch event, Emitter<GlobalApiResponseState> emitter) async {
    print("BankSearchBloc ${event.searchText}");
    final filteredBanks = _allBanks
        .where((bank) => (bank.bankName?.toLowerCase() ?? '')
        .contains(event.searchText.toLowerCase()))
        .toList();
    emitter(LoadFundBankListApiSuccessState(
      data: filteredBanks, message: '',));
  }

  fetchBankList(LoadFundBankListEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is LoadFundBankListFetch) {
      emitter(const ApiLoadingState());
      var header = {"client": AppConstants.clientId};
      try {
        ApiResult<LoadFundBankListResponse> apiResult = await loadFundBankListRepository.getLoadFundBankList(event.type.toString(),null,header);
        apiResult.when(success: (LoadFundBankListResponse response) async {
          _allBanks = response.details ?? [];
          emitter(LoadFundBankListApiSuccessState(
            data: _allBanks, message: '',));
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