import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FetchPdfResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';

import '../../../support/exceptions/AppException.dart';

class FileViewerRepository {
  NetworkService networkService = NetworkService();

  FileViewerRepository();

  Future<ApiResult<FetchPdfResponse>> fetchPdf(
      dynamic queryParamsArgs, dynamic bodyParams) async {
    try {
      final response =
          await networkService.get(ApiConstants.getPdf, queryParamsArgs, null);
      return ApiResult.success(data: FetchPdfResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
  Future<ApiResult<DefaultResponse>> fetchPdfTicket(
      dynamic queryParamsArgs, dynamic header,dynamic bodyParams) async {
    try {
      final response =
      await networkService.post(ApiConstants.getPdfTicket, queryParamsArgs,header,null);
      return ApiResult.success(data: DefaultResponse.fromJson(response));
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
