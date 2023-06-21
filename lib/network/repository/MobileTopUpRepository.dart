import 'package:mbank_app_flutter/network/base/ApiBaseHelper.dart';

import '../../support/exceptions/ExceptionManager.dart';
import '../ApiConstants.dart';
import '../apiResponse/TopUpResponse.dart';

class MobileTopUpRepository with ExceptionManager{
  ApiBaseHelper apiBaseHelper=ApiBaseHelper();
  MobileTopUpRepository();

  Future<TopUpResponse?>topUp(dynamic paramsArgs)async{
    final response=await apiBaseHelper.post(ApiConstants.topUp, paramsArgs)
        .catchError(handleError);
    if(response==null){
      return null;
    }
    return TopUpResponse.fromJson(response);
  }

}