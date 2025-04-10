import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/coopCalendarRespository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'calendar_event.dart';

class CoopCalendarBloc extends Bloc<CalendarEvent, ApiResponseState<PDFDocument>> {
  final CoopCalendarRepository coopCalendarRepository;

  CoopCalendarBloc({required this.coopCalendarRepository})
      : super(ApiResponseState.loading('')) {
    on<CoopCalendarFetchEvent>(coopCalendarFetchEvent);
  }

  void coopCalendarFetchEvent(CoopCalendarFetchEvent event,
      Emitter<ApiResponseState<PDFDocument>> emitter) async {
    emitter(ApiResponseState.loading("Loading Coop Calendar"));
    AppLog.e('Calendar Bloc', 'Loading Coop Calendar');
    try {
      ApiResult<PDFDocument> apiResult =
      await coopCalendarRepository.coopCalendarPdf();

      AppLog.e('Calendar Bloc', 'Complete Loading Coop Calendar');
      emitter(ApiResponseState.completed(apiResult as PDFDocument?));
    } on AppException catch (e) {
      AppLog.e('Calendar Bloc', 'Error Loading Coop Calendar');
      emitter(ApiResponseState.error(e.toString() as AppException));
    }
  }
}
