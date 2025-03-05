import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/Khanepani/KhanepaniCounter/Model/SelectCounterMode/KhanepaniGetCounterResponse.dart';

class KhanepaniCounterRepository {
  final NetworkService networkService = NetworkService();

  KhanepaniCounterRepository();

  Future<ApiResult<KhanepaniGetCounterResponse>> getKhanepaniCounterList(
      dynamic queryParams,dynamic headers) async {
    try {
      final response =
      await networkService.get(ApiConstants.getKhanepaniCounter, queryParams, headers);
      return ApiResult.success(data: KhanepaniGetCounterResponse.fromJson(response));
    } on AppException catch (exception) {
      return ApiResult.failure(error: exception);
    }
  }
}