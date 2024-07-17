import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/HomeState.dart';

import '../../../../network/apiResponse/BankingServiceResponse.dart';
import '../../../../network/apiResponse/CategoryResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/ApiResult.dart';
import '../../../../network/repository/HomeRepository.dart';
import '../../../../support/exceptions/AppException.dart';
import '../../../../support/utils/SharedPreferenceManager.dart';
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

      ///Load from database
      print("Loading userdetails from db");
      CustomerDetails? customerDetails =
          await homeRepository.getCustomerDetailsFromDB();
      if (customerDetails != null) {
        print("user detail from db: ${jsonEncode(customerDetails)}");
        emitter(ApiResponseState.completed(customerDetails));
      } else {
        print("no user details at db");
      }

      /// Load from Api
      print("Loading userdetails from network");

      ApiResult<CustomerDetailResponse> apiResult =
          await homeRepository.getCustomerDetail(params);

      apiResult.when(
          success: (CustomerDetailResponse customerDetailResponse) async {
           /* if (customerDetailResponse.details != null) {
              SharedPreferenceManager.setCustomerDetails(
                  customerDetailResponse.details!);
            }*/
        emitter(ApiResponseState.completed(customerDetailResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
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
