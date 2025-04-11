import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_event.dart';
import 'package:mbank_app_flutter/ui/services/airlines/bloc/airlines_state.dart';
import 'package:mbank_app_flutter/ui/services/airlines/flightBookView/model/FlightBookResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesFlightAvailabilityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesLocationsResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/FlightReserveResponse.dart';
import 'package:mbank_app_flutter/ui/services/airlines/model/pojo/FlightRequestPojo.dart';
import 'package:mbank_app_flutter/ui/services/airlines/repository/AirlinesRepository.dart';

class AirlinesBloc extends Bloc<AirlinesEvent, GlobalApiResponseState> {
  final AirlinesRepository repository;

  AirlinesBloc({required this.repository}) : super(const InitialState()) {
    on<FetchAirlinesNationalityEvent>(fetchAirlinesNationality);
    on<FetchAirlinesLocationEvent>(fetchAirlinesLocations);
    on<FetchFlightAvailabilityEvent>(fetchFlightAvailability);
    on<FlightReserveEvent>(reserveFlight);
    on<FlightBookEvent>(bookFlight);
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

  bookFlight(AirlinesEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FlightBookEvent) {
      emitter(const ApiLoadingState());
      try {
        FlightRequestPojo flightRequestPojo = event.flightRequestPojo;
        var params = {
          'serviceIdentifier': flightRequestPojo.services.uniqueIdentifier,
          "airlineId": flightRequestPojo.flightReserveResponse?.detail?.flightId ?? "",
          "flightId": flightRequestPojo.departureFlight?.flightId ?? "",
          "returnFlightId": flightRequestPojo.arrivalFlight?.flightId ?? "",
          "amount": flightRequestPojo.getTotalAmount(),
          "channel": "MOBILE",
          "reservationStatus": "OK",
          "feeTax": getTotalFreeTax(flightRequestPojo),
          "totalPassenger": flightRequestPojo.passengersList?.length ?? 0,
          "agencyCommission": flightRequestPojo.getTotalAgencyCommission(),
          "contactName": flightRequestPojo.contactPersonPojo?.name ?? "",
          "contactEmail": flightRequestPojo.contactPersonPojo?.email ?? "",
          "contactNumber": flightRequestPojo.contactPersonPojo?.mobileNumber ?? "",
          "issueTicketRequest": flightRequestPojo.passengersList?.map((passenger) {
                return {
                  "firstName": passenger.getFirstName(passenger.fullName),
                  "lastName": passenger.getLastName(passenger.fullName),
                  "nationality": passenger.nationality?.nationalityCode ?? "",
                  "paxRemarks": passenger.remarks ?? "",
                  "paxType": passenger.passengerType ?? "",
                  "title": passenger.title ?? "",
                  "gender": passenger.getGender(passenger.title),
                };
              }).toList() ??
              [],
          "mobilePin": event.mPin,
          "accountNumber": event.accountNumber,
        };

        ApiResult<FlightBookResponse> flightBookResponse = await repository.bookFlight(params);
        flightBookResponse.when(
          success: (FlightBookResponse response) async {
            emitter(FlightBookApiSuccessState(data: response));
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

  double getTotalFreeTax(FlightRequestPojo pojo) {
    double departureTotalTax = (pojo.departureFlight != null ? (getDouble(pojo.departureFlight?.tax) * pojo.passengersList?.length ?? 1) : 0.0);
    double arrivalTotalTax = (pojo.arrivalFlight != null ? (getDouble(pojo.arrivalFlight?.tax) * pojo.passengersList?.length ?? 1) : 0.0);
    return departureTotalTax + arrivalTotalTax;
  }

  getDouble(String? data) {
    return double.parse((data ?? "0.0"));
  }
}
