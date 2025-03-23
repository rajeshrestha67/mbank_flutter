import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountState.dart';

import '../../../../configs/Strings.dart';
import '../../../../network/apiResponse/AccountResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/ApiResult.dart';
import '../../../../support/exceptions/AppException.dart';
import '../repository/AccountRepository.dart';

class AccountBloc extends Bloc<AccountEvent, GlobalApiResponseState> {
  String tag = "AccountBloc";
  AccountRepository accountRepository;

  AccountBloc({required this.accountRepository}) : super(const InitialState()) {
    on<FetchAccount>(fetchAccount);
    on<FetchCustomerDetails>(fetchCustomerDetails);
    on<FetchCustomerDetailsFromDB>(fetchCustomerDetailsFromDB);
  }

  fetchAccount(FetchAccount event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      Map<String, String> params = {'additionalDetails': 'true', 'client': AppConstants.clientId};

      //load from api
      ApiResult<AccountResponse> apiResult = await accountRepository.getAccount(params);
      apiResult.when(success: (AccountResponse accountResponse) async {
        emitter(AccountFetchSuccessState(data: accountResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }

  fetchCustomerDetails(FetchCustomerDetails event, Emitter<GlobalApiResponseState> emitter) async {
    try {
      Map<String, String> params = {'additionalDetails': 'true', 'getBalanceOfPrimaryOnly': 'true'};

      ///Load from database
      CustomerDetails? customerDetails = await accountRepository.getCustomerDetailsFromDB();
      if (customerDetails != null) {
        emitter(FetchCustomerDetailsSuccessState<CustomerDetails>(data: customerDetails));
      }

      /// Load from Api
      ApiResult<CustomerDetailResponse> apiResult = await accountRepository.getCustomerDetail(params);

      apiResult.when(success: (CustomerDetailResponse customerDetailResponse) async {
        if (customerDetailResponse.details != null) {
          SharedPreferenceManager.setCustomerDetails(customerDetailResponse.details!);
        }
        emitter(FetchCustomerDetailsSuccessState<CustomerDetails>(data: customerDetailResponse.details));

      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }

  fetchCustomerDetailsFromDB(FetchCustomerDetailsFromDB event, Emitter<GlobalApiResponseState> emitter) async {
    try {
      ///Load from database
      CustomerDetails? customerDetails = await accountRepository.getCustomerDetailsFromDB();
      if (customerDetails != null) {
        emitter(FetchCustomerDetailsSuccessState<CustomerDetails>(data: customerDetails));
      }
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
