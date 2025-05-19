import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationEvent.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponse.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarEvent.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarState.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/Repository/CableCarRepository.dart';

class CableCarBloc extends Bloc<CableCarEvent,
    GlobalApiResponseState> {
  final CableCarRepository cableCarRepository;

  CableCarBloc({required this.cableCarRepository})
      : super(const InitialState()) {
    on<FetechCableCarDetailEvent>(CableCarDetails);
    on<RequestCableCarPayment>(CableCarPayment);
  }

  CableCarDetails(CableCarEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetechCableCarDetailEvent) {
      var param = {
        "service_identifier": event.serviceIdentifier,
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<CableCarResponse> apiResult = await cableCarRepository.getCableCarDetails(param, null);
        apiResult.when(success: (CableCarResponse response) async {
          emitter(CableCarDetailsApiSuccessState<CableCarResponse>(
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
  CableCarPayment(CableCarEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is RequestCableCarPayment) {
      var param = {
        "account_number": event.accountNumber,
        "service_identifier": event.serviceIdentifier,
        "mPin": event.mPin
      };
      var header = {
        'Content-Type': 'application/json'
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<DefaultResponse> apiResult = await cableCarRepository.payCableCar(param, header,event.cableCarRequestPojo);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(CableCarPaymentApiSuccessState<DefaultResponse>(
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