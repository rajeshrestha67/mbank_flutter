import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/GovernementRevenueResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/GovernmentRevenueRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'revenuePayment_event.dart';

String tag = "Revenue Payment Bloc";

class RevenuePaymentBloc extends Bloc<RevenuePaymentEvent, ApiResponseState>{
  final GovernmentRevenueRepository governmentRevenueRepository;

  RevenuePaymentBloc({required this.governmentRevenueRepository})
      : super(ApiResponseState.loading('')) {
    on<FetchRevenuePaymentDetails>(fetchRevenuePaymentDetails);
  }

  void fetchRevenuePaymentDetails(
      FetchRevenuePaymentDetails event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(" Loading Revenue Details"));
    AppLog.i(tag, 'Loading Revenue Payment');
    var paramsArgs = {
      'service_identifier': "government_revenue_payment",
      'voucherCode': event.voucherCode,
      'amount': event.amount,
    };
    AppLog.d("$tag voucher code", event.voucherCode);

    if(event.voucherCode.isNotEmpty && event.amount != null){
      try{
        ApiResult<GovernmentRevenueResponse> apiResult = await governmentRevenueRepository.fetchRevenueDetails(paramsArgs);
        apiResult.when(success: (GovernmentRevenueResponse governmentRevenueResponse) async {
          AppLog.e(tag, 'Complete fetching Revenue Details');
          emitter(ApiResponseState.completed(governmentRevenueResponse));
        }, failure: (AppException ex) async {
          emitter(ApiResponseState.error(ex));
          AppLog.e(tag, 'Error fetching Revenue Details \n $ex');
        });
      }on AppException catch (e) {
        emitter(ApiResponseState.error(e));
        AppLog.e(tag, 'Error fetching Revenue Details \n $e');
      }
    }else{
      emitter(ApiResponseState.error("Please Enter the given text field" as AppException));
    }

  }
}