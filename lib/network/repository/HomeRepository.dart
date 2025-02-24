
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';

import '../../support/database/database.dart';
import 'package:mbank_app_flutter/support/database/AppDatabaseHelper.dart';

import '../apiResponse/CategoryResponse.dart';
import '../apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../apiResponse/customerDetailResponse/CustomerDetails.dart';

class HomeRepository {
  NetworkService networkService = NetworkService();

  HomeRepository();

  Future<ApiResult<CustomerDetailResponse>> getCustomerDetail(
      Map<String, dynamic> params) async {
    try {
      final response =
          await networkService.get(ApiConstants.customerDetails, params, null);

      CustomerDetailResponse customerDetailResponse =
          CustomerDetailResponse.fromJson(response);
      CustomerDetails? customerDetails = customerDetailResponse.details;
      saveCustomerDetailToDB(customerDetails);
      return ApiResult.success(data: customerDetailResponse);
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<BankingServiceResponse>> getBankingService() async {
    try {
      final response = await networkService.get(
          "${ApiConstants.bankingServices}/${AppConstants.clientId}",
          null,
          null);
      BankingServiceResponse bankingResponse = BankingServiceResponse.fromJson(response);
      for (var data in bankingResponse.details ?? []) {
        if (data.uniqueIdentifier == "load_from_connectIps" && data.type == "feature") {
          SharedPreferenceManager.setIsLoadFundConnectIPS(
              data.status == "Active"
          ); //will set true if active else false
        }
      }
      return ApiResult.success(data: BankingServiceResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<CategoryResponse>> getCategoryWiseService() async {
    try {
      Map<String, String> params = {'withService': 'true'};
      final response =
          await networkService.get(ApiConstants.category, params, null);
      return ApiResult.success(data: CategoryResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  /// handle
  /// database event here

  void saveCustomerDetailToDB(CustomerDetails? customerDetails) async {
    AppDatabase database = await AppDatabaseHelper().getDatabaseInstance();
    if (customerDetails != null) {
      await database.customerDetailsDao.deleteAllCustomerDetails();
      await database.customerDetailsDao.insertCustomerDetails(customerDetails);
    }
  }

  Future<CustomerDetails?> getCustomerDetailsFromDB() async {
    AppDatabase database = await AppDatabaseHelper().getDatabaseInstance();
    List<CustomerDetails>? customerDetailsList =
        await database.customerDetailsDao.getAllCustomerDetails();
    if (customerDetailsList.isEmpty) {
      return null;
    }
    return customerDetailsList[0];
  }
}
