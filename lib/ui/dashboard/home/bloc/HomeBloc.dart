import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeState.dart';

import '../../../../network/apiResponse/BankingServiceResponse.dart';
import '../../../../network/apiResponse/CategoryResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/ApiResult.dart';
import '../../../../network/repository/HomeRepository.dart';
import '../../../../support/exceptions/AppException.dart';
import 'HomeEvent.dart';

class HomeBloc extends Bloc<HomeEvent, GlobalApiResponseState> {
  final HomeRepository homeRepository;

  HomeBloc({required this.homeRepository}) : super(const InitialState()) {
    on<FetchBankingService>(fetchBankingService);

    on<FetchCategoryWiseService>(fetchCategory);
  }

  fetchBankingService(FetchBankingService event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      ApiResult<BankingServiceResponse> apiResult = await homeRepository.getBankingService();
      apiResult.when(success: (BankingServiceResponse bankingServiceResponse) async {

        if(bankingServiceResponse.details!= null && bankingServiceResponse.details!.isNotEmpty){
          SharedPreferenceManager.setBankingService(bankingServiceResponse.details!);
        }
        emitter(BankingServiceSuccessState(data: bankingServiceResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }

  fetchCategory(FetchCategoryWiseService event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      ApiResult<CategoryResponse> apiResult = await homeRepository.getCategoryWiseService();
      apiResult.when(success: (CategoryResponse categoryResponse) async {
        emitter(CategorySuccessState(data: categoryResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
