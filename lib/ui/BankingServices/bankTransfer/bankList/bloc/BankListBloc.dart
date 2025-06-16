import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/bloc/BankListEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/bloc/BankListState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/repository/BankListRepository.dart';

class BankListBloc extends Bloc<BankListEvent, GlobalApiResponseState> {
  final BankListRepository bankListRepository;
  List<BankDetails> _allBanks = []; // Store all banks

  BankListBloc({required this.bankListRepository}) : super(const InitialState()) {
    on<BankListFetch>(fetchBankList);

    on<BankListSearch>(filterBank);
  }

  filterBank(BankListSearch event, Emitter<GlobalApiResponseState> emitter) async {
    print("BankSearchBloc ${event.searchText}");
    final filteredBanks = _allBanks.where((bank) => (bank.bankName?.toLowerCase() ?? '').contains(event.searchText.toLowerCase())).toList();
    emitter(BankListSuccessState(data: filteredBanks));
  }

  fetchBankList(BankListFetch event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    var params = {"coop": event.isCoop.toString()};

    try {
      ApiResult<BankListApiResponse> response = await bankListRepository.getBankList(params);
      response.when(
        success: (BankListApiResponse response) async {
          _allBanks = response.details ?? [];
          emitter(BankListSuccessState(data: _allBanks));
        },
        failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        },
      );
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
