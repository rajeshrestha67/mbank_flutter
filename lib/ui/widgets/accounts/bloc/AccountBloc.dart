import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/ui/widgets/accounts/bloc/AccountEvent.dart';

import '../../../../configs/Strings.dart';
import '../../../../network/apiResponse/AccountResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/AccountDetail.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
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
      List<AccountDetails>? accountDetailsList =
          await accountRepository.getAccount(params);
      if (accountDetailsList != null) {
        emitter(ApiResponseState.completed(accountDetailsList));
      } else {
        emitter(ApiResponseState.error(Strings.pleaseTryAgain));
      }
    } catch (ex) {
      debugPrint('$tag Exception $ex');
      emitter(ApiResponseState.error("exception "));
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
        debugPrint("$tag user detail from db: ${jsonEncode(customerDetails)}");
        List<AccountDetail>? accountDetailList = [];
        accountDetailList = customerDetails.accountDetail;
        if (accountDetailList != null && accountDetailList.isNotEmpty) {
          emitter(ApiResponseState.completed(accountDetailList));
        } else {
          emitter(ApiResponseState.error(Strings.pleaseTryAgain));
        }
      } else {
        debugPrint("$tag no user details at db");

        /// Load from Api
        debugPrint("$tag Loading userdetails from network");
        final customerDetailsList =
            await accountRepository.getCustomerDetail(params);
        if (customerDetailsList != null) {
          emitter(ApiResponseState.completed(customerDetailsList));
        } else {
          emitter(ApiResponseState.error(Strings.pleaseTryAgain));
        }
      }
    } catch (e) {
      debugPrint("$tag  error: $e");
      emitter(ApiResponseState.error("exception"));
    }
  }
}
