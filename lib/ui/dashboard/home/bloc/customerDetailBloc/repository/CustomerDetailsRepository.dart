import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/database/AppDatabaseHelper.dart';
import 'package:mbank_app_flutter/support/database/database.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

class CustomerDetailsRepository {
  NetworkService networkService = NetworkService();

  CustomerDetailsRepository();

  Future<ApiResult<CustomerDetailResponse>> getCustomerDetail(Map<String, dynamic> params) async {
    try {
      final response = await networkService.get(ApiConstants.customerDetails, params, null);
      CustomerDetailResponse customerDetailResponse = CustomerDetailResponse.fromJson(response);
      CustomerDetails? customerDetails = customerDetailResponse.details;
      saveCustomerDetailToDB(customerDetails);
      return ApiResult.success(data: customerDetailResponse);
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  /*
   handle
   database event here
   */

  void saveCustomerDetailToDB(CustomerDetails? customerDetails) async {
    AppDatabase database = await AppDatabaseHelper().getDatabaseInstance();
    if (customerDetails != null) {
      await database.customerDetailsDao.deleteAllCustomerDetails();
      await database.customerDetailsDao.insertCustomerDetails(customerDetails);
    }
  }

  Future<CustomerDetails?> getCustomerDetailsFromDB() async {
    AppDatabase database = await AppDatabaseHelper().getDatabaseInstance();
    List<CustomerDetails>? customerDetailsList = await database.customerDetailsDao.getAllCustomerDetails();
    if (customerDetailsList.isEmpty) {
      return null;
    }
    return customerDetailsList[0];
  }
}
