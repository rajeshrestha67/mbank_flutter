import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/BrokerEvent.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/BrokerState.dart';
import 'package:mbank_app_flutter/ui/services/Broker/bloc/reposiotry/BrokerRepository.dart';

class BrokerPaymentBloc extends Bloc<BrokerViewEvent,
    GlobalApiResponseState> {
  final BrokerPaymentRepository brokerPaymentRepository;

  BrokerPaymentBloc({required this.brokerPaymentRepository})
      : super(const InitialState()) {
    on<BrokerViewEventRequest>(brokerPayment);
    on<BrokerServiceChargeEventRequest>(brokerServiceCharge);
  }

  brokerPayment(BrokerViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is BrokerViewEventRequest) {
      emitter(const ApiLoadingState());
      var bodyParams = {
        'accountNumber': event.accountNumber,
        'amount': event.amount,
        'charge': event.charge,
        'brokerCode':event.brokerCode,
        'clientName':event.clientName,
        'clientId': event.clientName,
        'mobileNumber':event.mobileNumber,
        'remarks':event.remarks
      };
      var queryParam = {
        'mPin': event.mPin
      };
      try {
        ApiResult<DefaultResponse> apiResult = await brokerPaymentRepository.bokerPayment(queryParam, bodyParams);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(BrokerPaymentApiSuccessState<DefaultResponse>(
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
  brokerServiceCharge(BrokerViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is BrokerServiceChargeEventRequest) {
      if (event.showLoading) {
        emitter(const ApiLoadingState());
      }
      var params = {
        'amount': event.amount,
        'code': event.code,
      };
      try {
        ApiResult<DefaultResponse> apiResult = await brokerPaymentRepository.getBrokerServiceCharge
          (params, null);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(BrokerServiceChargeApiSuccessState<DefaultResponse>(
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