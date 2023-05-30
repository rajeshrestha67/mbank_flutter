import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';

import '../../../../configs/Strings.dart';
import '../../../../network/repository/HomeRepository.dart';
import 'HomeEvent.dart';

mixin CustomerDetailBloc on Bloc<HomeEvent, ApiResponseState> {}
mixin CategoryBloc on Bloc<HomeEvent, ApiResponseState> {}
mixin BankingServiceBloc on Bloc<HomeEvent, ApiResponseState> {}

class HomeBloc extends Bloc<HomeEvent, ApiResponseState>
    with CustomerDetailBloc, CategoryBloc, BankingServiceBloc {
  final HomeRepository homeRepository;

  HomeBloc({required this.homeRepository})
      : super(ApiResponseState.loading('')) {
    on<FetchUserDetail>(fetchUserDetail);

    on<FetchBankingService>(fetchBankingService);

    on<FetchCategoryWiseService>(fetchCategory);
  }

  fetchUserDetail(
      FetchUserDetail event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading('Loading...'));
    try {
      Map<String, String> params = {
        'additionalDetails': 'true',
        'getBalanceOfPrimaryOnly': 'true'
      };
      final response = await homeRepository.getCustomerDetail(params);
      if (response != null) {
        emitter(ApiResponseState.completed(response.details));
      } else {
        emitter(ApiResponseState.error(Strings.pleaseTryAgain));
      }
    } catch (e) {
      emitter(ApiResponseState.error("exception 1"));
    }
  }

  fetchBankingService(
      FetchBankingService event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(''));
    try {
      final response = await homeRepository.getBankingService();
      if (response != null) {
        emitter(ApiResponseState.completed(response.details));
      } else {
        emitter(ApiResponseState.error(Strings.pleaseTryAgain));
      }
    } catch (e) {
      emitter(ApiResponseState.error("exception 2"));
    }
  }

  fetchCategory(
      FetchCategoryWiseService event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(''));
    try {
      final response = await homeRepository.getCategoryWiseService();
      if (response != null) {
        emitter(ApiResponseState.completed(response.details));
      } else {
        emitter(ApiResponseState.error(Strings.pleaseTryAgain));
      }
    } catch (e) {
      emitter(ApiResponseState.error("exception 3"));
    }
  }
}
