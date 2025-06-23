import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_event.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/customer_detail_state.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/bloc/customerDetailBloc/repository/CustomerDetailsRepository.dart';

class CustomerDetailBloc extends Bloc<CustomerDetailEvent, GlobalApiResponseState> {
  final String TAG = "CustomerDetailBloc";
  final CustomerDetailsRepository repository;

  CustomerDetailBloc({required this.repository}) : super(const InitialState()) {
    on<FetchCustomerDetailEvent>(fetchUserDetail);
    on<FetchCustomerDetailFromDBEvent>(fetchUserDetailFromDB);
  }

  fetchUserDetail(CustomerDetailEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FetchCustomerDetailEvent) {
      emitter(const ApiLoadingState());
      try {
        Map<String, String> params = {'additionalDetails': 'true', 'getBalanceOfPrimaryOnly': 'false'};

        ///Load from database
        CustomerDetails? customerDetails = await repository.getCustomerDetailsFromDB();
        if (customerDetails != null) {
          AppLog.i(TAG, "customer details from db: ${jsonEncode(customerDetails)}");
          emitter(FetchCustomerDetailFromApiSuccessState(data: customerDetails));
        } else {
          print("no user details at db");
        }

        /// Load from Api
        print("Loading userdetails from network");
        ApiResult<CustomerDetailResponse> apiResult = await repository.getCustomerDetail(params);
        apiResult.when(success: (CustomerDetailResponse customerDetailResponse) async {
          emitter(FetchCustomerDetailFromApiSuccessState(data: customerDetailResponse.details));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }

  fetchUserDetailFromDB(CustomerDetailEvent event, Emitter<GlobalApiResponseState> emitter) async {
    AppLog.i(TAG, "Fetching customer detail from db");
    if (event is FetchCustomerDetailFromDBEvent) {
      try {
        ///Load from database
        CustomerDetails? customerDetails = await repository.getCustomerDetailsFromDB();
        if (customerDetails != null) {
          AppLog.i(TAG, "customer details from db: ${jsonEncode(customerDetails)}");
          emitter(FetchCustomerDetailFromDbSuccessState(data: customerDetails));
        } else {
          print("no user details at db");
          //todo: fetch customer detail from api
        }
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}
