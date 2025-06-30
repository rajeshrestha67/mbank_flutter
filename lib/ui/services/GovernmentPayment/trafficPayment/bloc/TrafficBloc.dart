import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficEvent.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/TrafficState.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/bloc/repository/TrafficRepository.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficDetails/TrafficBillResponse.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/trafficPayment/model/TrafficFiscalYear/TrafficFiscalYearResponse.dart';

class TrafficBloc extends Bloc<TrafficEvent, GlobalApiResponseState> {
  final TrafficRepository trafficRepository;

  TrafficBloc({required this.trafficRepository}) : super(const InitialState()) {
    on<FetchTrafficDetailsEvent>(fetchTrafficDetails);
    on<FetchTrafficFiscalYearEvent>(fetchTrafficFiscalYear);
    on<RequestTrafficPaymentEvent>(payTraffic);
  }
  fetchTrafficDetails(TrafficEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchTrafficDetailsEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'service_identifier': event.serviceIdentifier,
        'chitNumber': event.chitNumber,
        'fiscalYear': event.fiscalYear,
        'fiscalYearValue': event.fiscalYearValue,
        'provinceId': event.provinceId,
        'districtId': event.districtId
      };
      try {
        ApiResult<TrafficBillResponse> apiResult = await trafficRepository.fetchTrafficDetails(params);
        apiResult.when(success: (TrafficBillResponse response) async {
          emitter(TrafficDetailsSuccessState<TrafficBillResponse>(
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
  fetchTrafficFiscalYear(TrafficEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchTrafficFiscalYearEvent) {
      // emitter(const ApiLoadingState());
      var params = {
        'service_identifier': event.serviceIdentifier,
      };
      try {
        ApiResult<TrafficFiscalYearResponse> apiResult = await trafficRepository.fetchTrafficFiscalYear(params);
        apiResult.when(success: (TrafficFiscalYearResponse response) async {
          emitter(TrafficFiscalYearSuccessState<TrafficFiscalYearResponse>(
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
  payTraffic(TrafficEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is RequestTrafficPaymentEvent) {
      emitter(const ApiLoadingState());

      var queryParams = {
        'service_identifier': event.serviceIdentifier,
        'accountNo': event.accountNo,
      };

      try {
        ApiResult<DefaultResponse> apiResultResponse = await trafficRepository.requestTrafficPayment(queryParams, event
          .trafficPaymentPojo.hashResponse);
        apiResultResponse.when(success: (DefaultResponse response) async {
          emitter(TrafficPaymentSuccessState<DefaultResponse>(data: response));
        }, failure: (AppException ex) {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}