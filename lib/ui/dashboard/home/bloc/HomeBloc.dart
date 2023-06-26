import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';

import '../../../../configs/Strings.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/repository/HomeRepository.dart';
import '../../../../support/exceptions/AppException.dart';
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
      CustomerDetails? customerDetails = await homeRepository.getCustomerDetailsFromDB();
      if (customerDetails != null) {
        print("user detail from db: ${jsonEncode(customerDetails)}");
        emitter(ApiResponseState.completed(customerDetails));
      }else{
        print("no user details at db");
      }

      /// Load from Api
      print("Loading userdetails from network");

      final customerDetailsList =
          await homeRepository.getCustomerDetail(params);
      if (customerDetailsList != null) {
        emitter(ApiResponseState.completed(customerDetailsList));
      } else {
        emitter(ApiResponseState.error(AppException(Strings.pleaseTryAgain)));
      }
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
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
        emitter(ApiResponseState.error(AppException(Strings.pleaseTryAgain)));
      }
    }on AppException catch (e) {
      emitter(ApiResponseState.error(e));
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
        emitter(ApiResponseState.error(AppException(Strings.pleaseTryAgain)));
      }
    }on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
