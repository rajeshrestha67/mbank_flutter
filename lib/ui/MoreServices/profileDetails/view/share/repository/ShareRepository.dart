import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/database/AppDatabaseHelper.dart';
import 'package:mbank_app_flutter/support/database/database.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareDetails.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareResponse.dart';

class ShareRepository {
  NetworkService networkService = NetworkService();

  ShareRepository();

  Future<ApiResult<ShareResponse>> getShareDetails(Map<String, dynamic> params) async {
    try {
      final response = await networkService.get(ApiConstants.shareDetail, params, null);
      ShareResponse shareResponse = ShareResponse.fromJson(response);
      saveShareDetailsToDB(shareResponse.details);
      return ApiResult.success(data: shareResponse);
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }

  void saveShareDetailsToDB(List<ShareDetails>? shareDetailsList) async {
    AppDatabase database = await AppDatabaseHelper().getDatabaseInstance();
    if (shareDetailsList != null) {
      await database.shareDetailsDao.deleteAllShareDetails();
      await database.shareDetailsDao.insertShareDetailsList(shareDetailsList);
    }
  }

  Future<List<ShareDetails>> getShareDetailsFromDB() async {
    try {
      AppDatabase database = await AppDatabaseHelper().getDatabaseInstance();
      List<ShareDetails> shareDetailsList = await database.shareDetailsDao.getAllShareDetails();
      if (shareDetailsList.isEmpty) {
        return List.empty();
      }
      return shareDetailsList;
    } on AppException catch (e) {
      AppLog.i("ShareRepository", "error on : getShareDetailsFromDB(): ${e.message}");
      return List.empty();
    }
  }
}
