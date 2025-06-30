import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/bloc/RevenuePaymentState.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/bloc/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/model/GovernmentRevenuePaymentPojo.dart';
import 'package:mbank_app_flutter/ui/services/GovernmentPayment/revenuePayment/model/GovernmentRevenueResponse.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'revenuePayment_event.dart';

class RevenuePaymentBloc extends Bloc<RevenuePaymentEvent, GlobalApiResponseState> {
  final GovernmentRevenueRepository governmentRevenueRepository;

  RevenuePaymentBloc({required this.governmentRevenueRepository}) : super(const InitialState()) {
    on<FetchRevenuePaymentDetails>(fetchRevenuePaymentDetails);
    on<GovRevenuePaymentEvent>(govRevenuePay);
  }
  fetchRevenuePaymentDetails(RevenuePaymentEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchRevenuePaymentDetails) {
      emitter(const ApiLoadingState());
      var params = {
        'service_identifier': event.serviceIdentifier,
        'voucherCode': event.voucherCode,
        'amount': event.amount,
      };
      try {
        ApiResult<GovernmentRevenueResponse> apiResult = await governmentRevenueRepository.fetchRevenueDetails(params);
        apiResult.when(success: (GovernmentRevenueResponse response) async {
          emitter(RevenueDetailsSuccessState<GovernmentRevenueResponse>(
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
  govRevenuePay(RevenuePaymentEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is GovRevenuePaymentEvent) {
      emitter(const ApiLoadingState());

      var queryParams = {
        'service_identifier': event.serviceIdentifier,
        'account_number': event.accountNumber,
        'amount': event.amount,
        'mPin': event.mPin
      };

      try {
        ApiResult<DefaultResponse> apiResultResponse = await governmentRevenueRepository.requestGovRevenuePayment(queryParams, event
            .govRevenuePaymentPojo.hashResponse);
    apiResultResponse.when(success: (DefaultResponse response) async {
          emitter(RevenuePaymentSuccessState<DefaultResponse>(data: response));
        }, failure: (AppException ex) {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}
