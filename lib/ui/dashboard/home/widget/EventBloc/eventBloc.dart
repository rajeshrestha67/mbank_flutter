import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/EventResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/EventRepository.dart';

import '../../../../../support/exceptions/AppException.dart';
// import '../../../../../support/utils/extensions/AppLog.dart';

part 'eventsEvent.dart';

class EventBloc extends Bloc<EventsEvent, ApiResponseState> {
  final EventRepository eventRepository;

  EventBloc({required this.eventRepository})
      : super(ApiResponseState.loading("")) {
    on<FetchAllEvents>(fetchAllEvents);
  }

  void fetchAllEvents(
      FetchAllEvents event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Loading Fetching Events"));
    try {
      ApiResult<EventResponse> apiResult =
          await eventRepository.fetchEventsDetails();
      apiResult.when(success: (EventResponse evenResponse) async {
        emitter(ApiResponseState.completed(evenResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
