import 'dart:convert';

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/BankingServiceResponse.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../support/database/database.dart';
import 'package:mbank_app_flutter/support/database/AppDatabaseHelper.dart';
import '../../support/exceptions/ExceptionManager.dart';
import '../apiResponse/CategoryResponse.dart';
import '../apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../apiResponse/customerDetailResponse/CustomerDetails.dart';

class HomeRepository with ExceptionManager {
  NetworkService apiBaseHelper = NetworkService();

  HomeRepository();

  Future<CustomerDetails?> getCustomerDetail(
      Map<String, dynamic> params) async {
    final response = await apiBaseHelper
        .get(ApiConstants.customerdetails, params)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    CustomerDetails? customerDetails = CustomerDetailResponse.fromJson(response).details;
    saveCustomerDetailToDB(customerDetails);
    return customerDetails;
  }

  Future<BankingServiceResponse?> getBankingService() async {
    final response = await apiBaseHelper
        .get(ApiConstants.bankingServices + "/" + AppConstants.clientId, null)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return BankingServiceResponse.fromJson(response);
  }

  Future<CategoryResponse?> getCategoryWiseService() async {
    Map<String, String> params = {'withService': 'true'};
    final response = await apiBaseHelper
        .get(ApiConstants.category, params)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    return CategoryResponse.fromJson(response);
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
    List<CustomerDetails>? customerDetailsList = await database.customerDetailsDao.getAllCustomerDetails();
    if(customerDetailsList.isEmpty){
      return null;
    }
    return customerDetailsList[0];
  }
}
