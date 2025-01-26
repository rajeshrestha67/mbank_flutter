import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/FetchPdfResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerEvent.dart';
import 'package:mbank_app_flutter/ui/fileViewer/repository/FileViewerRepository.dart';

class FileViewerBloc extends Bloc<FileFetchEvent, ApiResponseState> {
  final FileViewerRepository fileViewerRepository;

  FileViewerBloc({required this.fileViewerRepository})
      : super(ApiResponseState.loading('')) {
    on<FileFetchEvent>(fetchFile);
  }

  fetchFile(FileViewerEvent event, Emitter<ApiResponseState> emitter) async {
    if (event is FileFetchEvent) {
      emitter(ApiResponseState.loading("loading file..."));
      var queryParams = {"transactionId": event.transactionId};

      try {
        ApiResult<FetchPdfResponse> fetchPdfResponse =
            await fileViewerRepository.fetchPdf(queryParams, null);
        fetchPdfResponse.when(
            success: (FetchPdfResponse fileFetchResponse) async {
              AppLog.i("FileViewerBloc", "url: ${fileFetchResponse.detail!.url!}");
              emitter(ApiResponseState.completed(fileFetchResponse));
            }, failure: (AppException e) async {
          emitter(ApiResponseState.error(e));
        });
      } on AppException catch (e) {
        emitter(ApiResponseState.error(e));
      }
    }
  }
}
