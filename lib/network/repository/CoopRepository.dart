import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../ApiConstants.dart';

class CoopRepository {
  NetworkService apiBaseHelper = NetworkService();

  final String coopActivityDetailUrl = "/getCoopdetail";

  Future<CoopActivitiesDetails> fetchCoopActivityDetails() async {
    final params = <String, String>{
      'clientId': AppConstants.clientId,
      'pageNo': "1"
    };
    final response = await apiBaseHelper.get(coopActivityDetailUrl,params);
    return CoopActivitiesDetails.fromJson(response);
  }
}
