import 'package:easy_pdf_viewer/easy_pdf_viewer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/coopCalendarRespository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/calendar/calendar_bloc/calendar_state.dart';

part 'calendar_event.dart';

class CoopCalendarBloc extends Bloc<CalendarEvent, GlobalApiResponseState> {
  final CoopCalendarRepository coopCalendarRepository;

  CoopCalendarBloc({required this.coopCalendarRepository}) : super(const InitialState()) {
    on<CoopCalendarFetchEvent>(coopCalendarFetchEvent);
  }

  void coopCalendarFetchEvent(CoopCalendarFetchEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    AppLog.e('Calendar Bloc', 'Loading Coop Calendar');
    try {
      ApiResult<PDFDocument> apiResult = await coopCalendarRepository.coopCalendarPdf();

      AppLog.e('Calendar Bloc', 'Complete Loading Coop Calendar');
      emitter(CalendarSuccessState(data: apiResult as PDFDocument?));
    } on AppException catch (ex) {
      AppLog.e('Calendar Bloc', 'Error Loading Coop Calendar');
      emitter(ApiErrorState(exception: ex));
    }
  }
}
