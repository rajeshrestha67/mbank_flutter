import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_event.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_state.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesLocationsResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/FlightReserveResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/repository/AirlinesRepository.dart';

class AirlinesBloc extends Bloc<AirlinesEvent, GlobalApiResponseState> {
  final AirlinesRepository repository;

  AirlinesBloc({required this.repository}) : super(const InitialState()) {
    on<FetchAirlinesNationalityEvent>(fetchAirlinesNationality);
    on<FetchAirlinesLocationEvent>(fetchAirlinesLocations);
    on<FetchFlightAvailabilityEvent>(fetchFlightAvailability);
    on<FlightReserveEvent>(reserveFlight);
  }

  fetchAirlinesNationality(AirlinesEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FetchAirlinesNationalityEvent) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<AirlinesNationalityResponse> airlinesNationalityResponse = await repository.getAirlinesNationality();
        airlinesNationalityResponse.when(
          success: (AirlinesNationalityResponse response) async {
            emitter(AirlinesNationalityApiSuccessState(data: response));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  fetchAirlinesLocations(AirlinesEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FetchAirlinesLocationEvent) {
      // emitter(const ApiLoadingState());
      try {
        ApiResult<AirlinesLocationsResponse> airlinesLocationsResponse = await repository.getAirlinesLocations();
        airlinesLocationsResponse.when(
          success: (AirlinesLocationsResponse response) async {
            emitter(AirlinesLocationApiSuccessState(data: response));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  fetchFlightAvailability(AirlinesEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FetchFlightAvailabilityEvent) {
      emitter(const ApiLoadingState());
      try {
        var params = {
          'serviceIdentifier': event.flightAvailabilityRequestPojo.serviceIdentifier,
          'flightDate': event.flightAvailabilityRequestPojo.flightDate,
          'returnDate': event.flightAvailabilityRequestPojo.returnDate,
          'sectorFrom': event.flightAvailabilityRequestPojo.sectorFrom,
          'sectorTo': event.flightAvailabilityRequestPojo.sectorTo,
          'tripType': event.flightAvailabilityRequestPojo.tripType,
          'adultNumber': event.flightAvailabilityRequestPojo.adultNumber,
          'childNumber': event.flightAvailabilityRequestPojo.childNumber,
          'nationality': event.flightAvailabilityRequestPojo.nationality,
        };

        ApiResult<AirlinesFlightAvailabilityResponse> flightAvailabilityResponse = await repository.getFlightAvailability(params);
        flightAvailabilityResponse.when(
          success: (AirlinesFlightAvailabilityResponse response) async {
            emitter(FlightAvailabilityApiSuccessState(data: response));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  reserveFlight(AirlinesEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FlightReserveEvent) {
      emitter(const ApiLoadingState());
      try {
        var params = {
          'serviceIdentifier': event.flightReservePojo.serviceIdentifier,
          'flightId': event.flightReservePojo.flightId,
          'returnFlightId': event.flightReservePojo.returnFlightId,
          'amount': event.flightReservePojo.amount,
          'cashBack': event.flightReservePojo.cashBack,
        };

        ApiResult<FlightReserveResponse> flightReserveResponse = await repository.reserveFlight(params);
        flightReserveResponse.when(
          success: (FlightReserveResponse response) async {
            emitter(FlightReserveApiSuccessState(data: response));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}
