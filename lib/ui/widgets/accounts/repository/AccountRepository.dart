import 'package:mbank_app_flutter/support/exceptions/ExceptionManager.dart';

import '../../../../network/ApiConstants.dart';
import '../../../../network/apiResponse/AccountResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetailResponse.dart';
import '../../../../network/apiResponse/customerDetailResponse/CustomerDetails.dart';
import '../../../../network/base/NetworkService.dart';
import '../../../../support/database/AppDatabaseHelper.dart';
import '../../../../support/database/database.dart';

class AccountRepository with ExceptionManager {
  NetworkService apiBaseHelper = NetworkService();

  AccountRepository();

  Future<List<AccountDetails>?> getAccount(Map<String, dynamic> params) async {
    final response = await apiBaseHelper
        .get(ApiConstants.accounts, params)
        .catchError(handleError);
    if (response == null) {
      return null;
    }
    AccountResponse accountResponse = AccountResponse.fromJson(response);
    List<AccountDetails>? accountDetailsList = accountResponse.details;
    return accountDetailsList;
  }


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
