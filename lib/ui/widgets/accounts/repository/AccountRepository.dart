import 'package:mbank_app_flutter/network/base/ApiResult.dart';

import '../../../../network/ApiConstants.dart';
import '../../../../network/apiResponse/AccountResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/NetworkService.dart';
import '../../../../support/database/AppDatabaseHelper.dart';
import '../../../../support/database/database.dart';
import '../../../../support/exceptions/AppException.dart';

class AccountRepository {
  NetworkService networkService = NetworkService();

  AccountRepository();

  Future<ApiResult<AccountResponse>> getAccount(
      Map<String, dynamic> params) async {
    try {
      final response =
          await networkService.get(ApiConstants.accounts, params, null);
      return ApiResult.success(data: AccountResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  Future<ApiResult<CustomerDetailResponse>> getCustomerDetail(
      Map<String, dynamic> params) async {
    try {
      final response =
          await networkService.get(ApiConstants.customerdetails, params, null);

      CustomerDetailResponse customerDetailResponse =
          CustomerDetailResponse.fromJson(response);
      saveCustomerDetailToDB(customerDetailResponse.details);
      return ApiResult.success(data: customerDetailResponse);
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
