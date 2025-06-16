import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/EventResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/EventRepository.dart';
import 'package:mbank_app_flutter/ui/dashboard/home/widget/EventBloc/eventState.dart';

import '../../../../../support/exceptions/AppException.dart';

part 'eventsEvent.dart';

class EventBloc extends Bloc<EventsEvent, GlobalApiResponseState> {
  final EventRepository eventRepository;

  EventBloc({required this.eventRepository}) : super(const InitialState()) {
    on<FetchAllEvents>(fetchAllEvents);
  }

  void fetchAllEvents(FetchAllEvents event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      ApiResult<EventResponse> apiResult = await eventRepository.fetchEventsDetails();
      apiResult.when(success: (EventResponse evenResponse) async {
        emitter(EventApiSuccessState(data: evenResponse.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
