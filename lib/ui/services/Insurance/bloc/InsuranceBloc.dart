import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/InsuranceState.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/bloc/repository/InsuranceRepository.dart';
import 'package:mbank_app_flutter/ui/services/Insurance/model/InsuranceGeneric/InsuranceGenericResponse.dart';

import 'InsuranceEvent.dart';

class InsuranceBloc extends Bloc<InsuranceEvent, GlobalApiResponseState> {
  final InsuranceRepository insuranceRepository;

  InsuranceBloc({required this.insuranceRepository}) : super(const InitialState()) {
    on<FetchInsurancePolicyEvent>(fetchInternetGenericPackages);
    on<RequestInsurancePaymentEvent>(paymentInsurance);
  }
  fetchInternetGenericPackages(InsuranceEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchInsurancePolicyEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'username': event.username,
        'dob':event.dob,
        'service_identifier': event.serviceIdentifier
      };
      try {
        ApiResult<InsuranceGenericResponse> apiResult = await insuranceRepository.fetchInsuranceGenericPolicy(params);
        apiResult.when(success: (InsuranceGenericResponse response) async {
          emitter(InsuranceGenericPolicySuccessState<InsuranceGenericResponse>(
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
  paymentInsurance(InsuranceEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is RequestInsurancePaymentEvent) {
      emitter(const ApiLoadingState());

      var queryParams = {
        'service_identifier': event.serviceIdentifier,
        'account_number': event.accountNumber,
        'username': event.username,
        'dob': event.dob,
        'amount': event.amount,
        'mPin': event.mPin
      };

      try {
        ApiResult<DefaultResponse> apiResultResponse = await insuranceRepository.insurancePayment(queryParams, event
            .insurancePojo.hashResponse);
        apiResultResponse.when(success: (DefaultResponse response) async {
          emitter(InsurancePaymentSuccessState<DefaultResponse>(data: response));
        }, failure: (AppException ex) {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}