import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

import '../../../../network/apiResponse/BankingServiceResponse.dart';
import '../../../../network/apiResponse/CategoryResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/ApiResult.dart';
import '../../../../network/repository/HomeRepository.dart';
import '../../../../support/exceptions/AppException.dart';
import 'HomeEvent.dart';

mixin CategoryBloc on Bloc<HomeEvent, ApiResponseState> {}
mixin BankingServiceBloc on Bloc<HomeEvent, ApiResponseState> {}

class HomeBloc extends Bloc<HomeEvent, ApiResponseState>
    with  CategoryBloc, BankingServiceBloc {
  final HomeRepository homeRepository;

  HomeBloc({required this.homeRepository})
      : super(ApiResponseState.loading('')) {
    on<FetchBankingService>(fetchBankingService);

    on<FetchCategoryWiseService>(fetchCategory);
  }



  fetchBankingService(
      FetchBankingService event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(''));
    try {
      ApiResult<BankingServiceResponse> apiResult =
          await homeRepository.getBankingService();
      apiResult.when(
          success: (BankingServiceResponse bankingServiceResponse) async {

        emitter(ApiResponseState.completed(bankingServiceResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  fetchCategory(
      FetchCategoryWiseService event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(''));
    try {
      ApiResult<CategoryResponse> apiResult =
          await homeRepository.getCategoryWiseService();
      apiResult.when(success: (CategoryResponse categoryResponse) async {
        emitter(ApiResponseState.completed(categoryResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
