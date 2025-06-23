import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareResponse.dart';

class ShareRepository {
  NetworkService networkService = NetworkService();

  ShareRepository();

  Future<ApiResult<ShareResponse>> getShareDetails(Map<String, dynamic> params) async {
    try {
      final response = await networkService.get(ApiConstants.shareDetail, params, null);
      ShareResponse shareResponse = ShareResponse.fromJson(response);
      return ApiResult.success(data: shareResponse);
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
