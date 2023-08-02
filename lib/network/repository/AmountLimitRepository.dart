
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';
import '../apiResponse/LimitResponse.dart';
import '../base/ApiResult.dart';
import '../base/NetworkService.dart';

class AmountLimitRepository {

  NetworkService networkService=NetworkService();
  AmountLimitRepository();

  Future<ApiResult<LimitResponse>> getLimit(dynamic queryParamsArgs) async {
    try {
      final response =
      await networkService.get(ApiConstants.amountLimit, queryParamsArgs,null);
      return ApiResult.success(data: LimitResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }


}