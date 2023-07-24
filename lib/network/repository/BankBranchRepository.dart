

import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

import '../apiResponse/BankBranchResponse.dart';
import '../base/ApiResult.dart';

class BankBranchRepository {

  NetworkService networkService=NetworkService();

  BankBranchRepository();

  Future<ApiResult<BankBranchResponse>> getBankBranch( Map<String, dynamic> params)async{
    try{
      final response=await networkService.get(ApiConstants.bankBranches,null,params);
      return ApiResult.success(data: BankBranchResponse.fromJson(response));

    }on AppException catch(e){
      return ApiResult.failure(error: e);

    }
  }

}