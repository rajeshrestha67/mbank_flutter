import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/FetchPdfResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerEvent.dart';
import 'package:mbank_app_flutter/ui/fileViewer/fileViewerBloc/FileViewerState.dart';
import 'package:mbank_app_flutter/ui/fileViewer/repository/FileViewerRepository.dart';

class FileViewerBloc extends Bloc<FileViewerEvent, GlobalApiResponseState> {
  final FileViewerRepository fileViewerRepository;

  FileViewerBloc({required this.fileViewerRepository})
      :  super(const InitialState()) {
    on<FileFetchEvent>(fetchFile);
    on<PdfTicketFileFetchEvent>(fetchPdfTicketFile);
  }

  fetchFile(FileViewerEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FileFetchEvent) {
      emitter(const ApiLoadingState());
      var queryParams = {"transactionId": event.transactionId};

      try {
        ApiResult<FetchPdfResponse> apiResult = await fileViewerRepository.fetchPdf(queryParams, null);
        apiResult.when(success: (FetchPdfResponse response) async {
          emitter(FileViewerApiSuccessState<FetchPdfResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
  fetchPdfTicketFile(FileViewerEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is PdfTicketFileFetchEvent) {
      emitter(const ApiLoadingState());
      var queryParams = {
        "transactionIdentifier": event.transactionId,
        "uniqueIdentifier": event.uniqueIdentifier
      };
      var header = {
        "client" : AppConstants.clientId
      };

      try {
        ApiResult<DefaultResponse> apiResult = await fileViewerRepository.fetchPdfTicket(queryParams, header,null);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(FileViewerPdfTicketApiSuccessState<DefaultResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}
