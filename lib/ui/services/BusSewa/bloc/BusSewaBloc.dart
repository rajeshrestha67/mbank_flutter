import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/BrokerEvent.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaList/BusSewaTripResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaLocationResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/Model/BusSewaSeatBooking/BusSewaSeatBookingResponse.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaEvent.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/BusSewaState.dart';
import 'package:mbank_app_flutter/ui/services/BusSewa/bloc/Repository/BusSewaRespository.dart';

class BusSewaBloc extends Bloc<BusSewaEvent,
    GlobalApiResponseState> {
  final BusSewaRepository busSewaRepository;
  List<BusSewaLocationResponse> _allFilteredSearch = [];

  BusSewaBloc({required this.busSewaRepository})
      : super(const InitialState()) {
    on<BusSewaLocationRequest>(busSewaLocation);
    on<BusSewaLocationListSearch>(filterLocation);
    on<BusSewaTripsRequest>(busSewaTrips);
    on<BusSewaSeatBookingRequest>(busSewaSeatBooking);
    on<BusSewaPaymentRequest>(busSewaPayment);
  }
  filterLocation(BusSewaLocationListSearch event, Emitter<GlobalApiResponseState> emitter) async {
    print("SearchBloc ${event.searchText}");

    final filteredSearch = _allFilteredSearch
        .where((searchText) => searchText.details
        ?.any((detail) => detail.toLowerCase().contains(event.searchText.toLowerCase())) ?? false)
        .toList();

    emitter(BusSewaLocationApiSuccessState(
      data: filteredSearch,
      message: '',
    ));
  }

  busSewaLocation(BusSewaEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is BusSewaLocationRequest) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<BusSewaLocationResponse> apiResult = await busSewaRepository.getBusSewaLocation(null, null);
        apiResult.when(success: (BusSewaLocationResponse response) async {
          emitter(BusSewaLocationApiSuccessState<BusSewaLocationResponse>(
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

  busSewaTrips(BusSewaEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is BusSewaTripsRequest) {
      var params = {
        'fromSector': event.fromSector,
        'toSector': event.toSector,
        'departureDate': event.departureDate,
        'shift': event.shift,
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<BusSewaTripResponse> apiResult = await busSewaRepository.getBusSewaTrips(params, null);
        apiResult.when(success: (BusSewaTripResponse response) async {
          emitter(BusSewaTripsApiSuccessState<BusSewaTripResponse>(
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
  busSewaSeatBooking(BusSewaEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is BusSewaSeatBookingRequest) {
      var params = {
        'amount': event.amount
      };
      var body = {
        'busId': event.busId,
        'seats': event.seats,
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<BusSewaSeatBookingResponse> apiResult = await busSewaRepository.getBusSewaSeatBooking(params, body);
        apiResult.when(success: (BusSewaSeatBookingResponse response) async {
          emitter(BusSewaSeatBookingApiSuccessState<BusSewaSeatBookingResponse>(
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
  busSewaPayment(BusSewaEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is BusSewaPaymentRequest) {
      var params = {
        'mPin': event.mPin
      };
      var body = {
        'seats': event.busSewaRequestPojo.selectedSeatsList,
        'busId': event.busSewaRequestPojo.busSewaTripDetails?.id.toString() ?? "",
        'amount': event.busSewaRequestPojo.busSewaTripDetails?.ticketPrice ?? "0",
        'accountNo': event.accountNumber,
        'from': event.busSewaRequestPojo.fromLocation,
        'to': event.busSewaRequestPojo.toLocation,
        'ticketId': event.busSewaRequestPojo.ticketId,
        'tripHashCode': event.busSewaRequestPojo.busSewaTripDetails?.tripHashcode ?? "",
        'bookingHashValue': event.busSewaRequestPojo.bookingHashValue,
        'boardingPoint': event.busSewaRequestPojo.boardingPoint,
        'contactName': event.busSewaRequestPojo.contactName,
        'contactNumber': event.busSewaRequestPojo.contactNumber,
        'contactEmail': event.busSewaRequestPojo.contactEmail,
        'remarks': event.busSewaRequestPojo.remarks,
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<DefaultResponse> apiResult = await busSewaRepository.payBusSewa(params, body);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(BusSewapaymentApiSuccessState<DefaultResponse>(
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