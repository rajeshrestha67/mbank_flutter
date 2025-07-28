import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/KhanepaniBillResponse.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/Repository/KhanepaniRepository.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KUKL/model/KuklInquiry/KuklInquiryResponse.dart';

class KhanepaniBloc extends Bloc<KhanepaniViewEvent,
    GlobalApiResponseState> {
  final KhanepaniRepository khanepaniRepository;

  KhanepaniBloc({required this.khanepaniRepository})
      : super(const InitialState()) {
    on<KhanepaniViewEventRequest>(khanepaniBill);
    on<KuklInquiryEventRequest>(kuklInquiry);
    on<KuklPaymentRequest>(kuklPayment);
  }

  khanepaniBill(KhanepaniViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is KhanepaniViewEventRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'customer_code': event.customerCode,
        'counter': event.counter,
        'month_id': event.monthId,
      };
      try {
        ApiResult<KhanepaniBillResponse> apiResult = await khanepaniRepository.khanePaniBill(params, null);
        apiResult.when(success: (KhanepaniBillResponse response) async {
          emitter(KhanepaniBillApiSuccessState<KhanepaniBillResponse>(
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
  kuklInquiry(KhanepaniViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is KuklInquiryEventRequest) {
      emitter(const ApiLoadingState());

      try {
        ApiResult<KuklInquiryResponse> apiResult = await khanepaniRepository.kuklInquiry(event.kuklPojo.hashResponse, null);
        apiResult.when(success: (KuklInquiryResponse response) async {
          emitter(KuklInquiryApiSuccessState<KuklInquiryResponse>(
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
  kuklPayment(KhanepaniViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is KuklPaymentRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'mPin': event.mPin,
        'accountNo': event.accountNo,
      };
      var bodyParam = {
        'type': event.type,
        'amount': event.amount,
        'sessionInfo': event.sessionInfo,
        event.customerType:event.customercode,
        'counter':event.counter
      };
      try {
        ApiResult<DefaultResponse> apiResult = await khanepaniRepository.kuklPayment(params, bodyParam);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(KuklPaymentApiSuccessState<DefaultResponse>(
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