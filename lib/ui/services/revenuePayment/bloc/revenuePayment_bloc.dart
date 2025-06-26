import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/model/GovernementRevenueResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/services/revenuePayment/bloc/RevenuePaymentState.dart';

part 'revenuePayment_event.dart';

String tag = "Revenue Payment Bloc";

class RevenuePaymentBloc extends Bloc<RevenuePaymentEvent, GlobalApiResponseState> {
  final GovernmentRevenueRepository governmentRevenueRepository;

  RevenuePaymentBloc({required this.governmentRevenueRepository}) : super(const InitialState()) {
    on<FetchRevenuePaymentDetails>(fetchRevenuePaymentDetails);
  }
  fetchRevenuePaymentDetails(RevenuePaymentEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchRevenuePaymentDetails) {
      emitter(const ApiLoadingState());
      var params = {
        'service_identifier': "government_revenue_payment",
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
}
