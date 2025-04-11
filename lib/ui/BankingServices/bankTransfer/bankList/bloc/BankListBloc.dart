import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/BankListApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/bloc/BankListEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/bankTransfer/bankList/repository/BankListRepository.dart';

class BankListBloc extends Bloc<BankListEvent, ApiResponseState> {
  final BankListRepository bankListRepository;
  List<BankDetails> _allBanks = []; // Store all banks

  BankListBloc({required this.bankListRepository})
      : super(ApiResponseState.loading('')) {
    on<BankListFetch>(fetchBankList);

    on<BankListSearch>(filterBank);
  }

  filterBank(BankListSearch event, Emitter<ApiResponseState> emitter) async {
    print("BankSearchBloc ${event.searchText}");
    final filteredBanks = _allBanks
        .where((bank) => (bank.bankName?.toLowerCase() ?? '')
            .contains(event.searchText.toLowerCase()))
        .toList();
    emitter(ApiResponseState.completed(filteredBanks));
  }

  fetchBankList(BankListFetch event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(''));
    var params = {"coop": event.isCoop.toString()};

    try {
      ApiResult<BankListApiResponse> response =
          await bankListRepository.getBankList(params);
      response.when(
        success: (BankListApiResponse response) async {
          _allBanks = response.details ?? [];
          emitter(ApiResponseState.completed(_allBanks));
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
