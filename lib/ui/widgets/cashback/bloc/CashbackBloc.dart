import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CashbackApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/repository/CashbackRepository.dart';

class CashbackBloc extends Bloc<CashbackEvent, ApiResponseState> {
  final CashbackRepository cashbackRepository;

  CashbackBloc({required this.cashbackRepository})
      : super(ApiResponseState.loading('')) {
    on<GetCashbackEvent>(getCashback);
  }

  getCashback(CashbackEvent event, Emitter<ApiResponseState> emitter) async {
    if (event is GetCashbackEvent) {
      emitter(ApiResponseState.loading(''));
      var params = {
        "amount": event.cashbackPojo.amount,
        // "service": event.cashbackPojo.service,
        "serviceId": event.cashbackPojo.serviceId
      };

      try {
        ApiResult<CashbackApiResponse> cashbackResponse =
            await cashbackRepository.getCashback(params, null);
        cashbackResponse.when(
          success: (CashbackApiResponse cashbackApiResponse) async {
            emitter(ApiResponseState.completed(cashbackApiResponse));
          },
          failure: (AppException ex) async {
            emitter(ApiResponseState.error(ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiResponseState.error(e));
      }
    }
  }
}
