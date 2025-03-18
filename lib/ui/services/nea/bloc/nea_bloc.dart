import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_event.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/nea_state.dart';
import 'package:mbank_app_flutter/ui/services/nea/bloc/repository/NeaRepository.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaBillDetailResponse.dart';
import 'package:mbank_app_flutter/ui/services/nea/model/NeaBillPaymentResponse.dart';

class NeaBloc extends Bloc<NeaEvent, GlobalApiResponseState> {
  final NeaRepository repository;

  NeaBloc({required this.repository}) : super(const InitialState()) {
    on<NeaEvent>(fetchNeaBillDetails);
    on<NeaBillPaymentEvent>(neaBillPay);
  }

  fetchNeaBillDetails(NeaEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is NeaFetchDetailsEvent) {
      emitter(const ApiLoadingState());

      var bodyParams = {
        "scno": event.neaDetailPojo.scno,
        "office_code": event.neaDetailPojo.officeCode,
        "customerId": event.neaDetailPojo.customerId,
        "service_identifier": event.neaDetailPojo.serviceIdentifier,
      };
      try {
        ApiResult<NeaBillDetailResponse> neaBillDetailResponse = await repository.getNeaBillDetails(bodyParams);
        neaBillDetailResponse.when(success: (NeaBillDetailResponse response) async {
          emitter(NeaDetailsFetchSuccessState<NeaBillDetailResponse>(data: response));
        }, failure: (AppException ex) {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }

  neaBillPay(NeaEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is NeaBillPaymentEvent) {
      emitter(const ApiLoadingState());

      var queryParams = {
        "service_identifier": event.neaBillPaymentPojo.serviceIdentifier,
        "scno": event.neaBillPaymentPojo.scno,
        "office_code": event.neaBillPaymentPojo.officeCode,
        "customerId": event.neaBillPaymentPojo.customerId,
        "customerName": event.neaBillPaymentPojo.customerName,
        "amount": event.neaBillPaymentPojo.amount,
        "account_number": event.neaBillPaymentPojo.accountNumber,
        "mPin": event.neaBillPaymentPojo.mPin,
      };

      try {
        ApiResult<NeaBillPaymentResponse> neaBillPaymentResponse = await repository.payNeaBill(queryParams, event.neaBillPaymentPojo.hashResponse);
        neaBillPaymentResponse.when(success: (NeaBillPaymentResponse response) async {
          emitter(NeaBillPaymentSuccessState<NeaBillPaymentResponse>(data: response));
        }, failure: (AppException ex) {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}
