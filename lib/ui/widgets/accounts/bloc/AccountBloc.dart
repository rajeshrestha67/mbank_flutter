import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';

import '../../../../configs/Strings.dart';
import '../../../../network/apiResponse/AccountResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/ApiResult.dart';
import '../../../../support/exceptions/AppException.dart';
import '../repository/AccountRepository.dart';

class AccountBloc extends Bloc<AccountEvent, ApiResponseState> {
  String tag = "AccountBloc";
  AccountRepository accountRepository;

  AccountBloc({required this.accountRepository})
      : super(ApiResponseState.loading('')) {
    on<FetchAccount>(fetchAccount);
    on<FetchCustomerDetails>(fetchCustomerDetails);
  }

  fetchAccount(FetchAccount event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading('Loading...'));
    try {
      Map<String, String> params = {
        'additionalDetails': 'true',
        'client': AppConstants.clientId
      };

      //load from api
      ApiResult<AccountResponse> apiResult =
          await accountRepository.getAccount(params);
      apiResult.when(success: (AccountResponse accountResponse) async {
        emitter(ApiResponseState.completed(accountResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  fetchCustomerDetails(
      FetchCustomerDetails event, Emitter<ApiResponseState> emitter) async {
    //emitter(ApiResponseState.loading('Loading...'));
    try {
      Map<String, String> params = {
        'additionalDetails': 'true',
        'getBalanceOfPrimaryOnly': 'true'
      };

      ///Load from database
      debugPrint("$tag Loading userdetails from db");
      CustomerDetails? customerDetails =
          await accountRepository.getCustomerDetailsFromDB();
      if (customerDetails != null) {
        print("user detail from db: ${jsonEncode(customerDetails)}");
        emitter(ApiResponseState.completed(customerDetails));
      } else {
        print("no user details at db");
      }

      /// Load from Api
      print("Loading userdetails from network");

      ApiResult<CustomerDetailResponse> apiResult =
          await accountRepository.getCustomerDetail(params);

      apiResult.when(
          success: (CustomerDetailResponse customerDetailResponse) async {
        if (customerDetailResponse.details != null) {
          SharedPreferenceManager.setCustomerDetails(
              customerDetailResponse.details!);
        }
        emitter(ApiResponseState.completed(customerDetailResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
