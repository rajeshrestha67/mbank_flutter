import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiBaseHelper.dart';

import '../ApiConstants.dart';

class CoopRepository {
  ApiBaseHelper apiBaseHelper = ApiBaseHelper();

  final String coopActivityDetailUrl = "/getCoopdetail";

  Future<CoopActivitiesDetails> fetchCoopActivityDetails() async {
    final params = <String, String>{
      'clientId': ApiConstants.clientId,
      'pageNo': "1"
    };
    final response = await apiBaseHelper.get(coopActivityDetailUrl,params);
    return CoopActivitiesDetails.fromJson(response);
  }
}
