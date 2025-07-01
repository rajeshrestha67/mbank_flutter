import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/LoanDetailResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/LoanScheduleResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanSchedule/ScheduleLoanDetailResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/loan/model/loanStatement/LoanStatementResponse.dart';

class LoanRepository {
  String tag = "LoanRepository";
  NetworkService networkService = NetworkService();

  LoanRepository();

  Future<ApiResult<LoanDetailResponse>> getCustomerLoanDetails(dynamic queryParamsArgs) async {
    try {
      final response = await networkService.get(ApiConstants.customerLoanDetails, queryParamsArgs, null);
      return ApiResult.success(data: LoanDetailResponse.fromJson(response));
    } on AppException catch (ex) {
      AppLog.e(tag, ex.message);
      return ApiResult.failure(error: ex);
    }
  }

  Future<ApiResult<ScheduleLoanDetailResponse>> getScheduledLoanDetails(dynamic queryParamsArgs) async {
    try {
      final response = await networkService.get(ApiConstants.scheduleLoanDetails, queryParamsArgs, null);
      return ApiResult.success(data: ScheduleLoanDetailResponse.fromJson(response));
    } on AppException catch (ex) {
      AppLog.e(tag, ex.message);
      return ApiResult.failure(error: ex);
    }
  }

  Future<ApiResult<LoanStatementResponse>> getLoanStatement(dynamic queryParamsArgs) async {
    try {
      final response = await networkService.get(ApiConstants.loanStatement, queryParamsArgs, null);
      return ApiResult.success(data: LoanStatementResponse.fromJson(response));
    } on AppException catch (ex) {
      AppLog.e(tag, ex.message);
      return ApiResult.failure(error: ex);
    }
  }

  Future<ApiResult<LoanScheduleResponse>> getLoanSchedule(dynamic queryParamsArgs) async {
    try {
      final response = await networkService.get(ApiConstants.loanSchedule, queryParamsArgs, null);
      return ApiResult.success(data: LoanScheduleResponse.fromJson(response));
    } on AppException catch (ex) {
      AppLog.e(tag, ex.message);
      return ApiResult.failure(error: ex);
    }
  }


}
