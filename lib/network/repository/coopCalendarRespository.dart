import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/NetworkService.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import '../../support/exceptions/AppException.dart';
import '../ApiConstants.dart';

class CoopCalendarRepository {
  final NetworkService networkService = NetworkService();

  Future<ApiResult<PDFDocument>> coopCalendarPdf() async {
    try {
      final response = await networkService.get(
          "${ApiConstants.coopCalendarPdf}/${AppConstants.clientId}.pdf",
          null,
          null
      );
      AppLog.i("Coop Calendar Respo", "$response");

      return ApiResult.success(data: response);
    } on AppException catch (e) {
      return ApiResult.failure(error: e);
    }
  }
}
