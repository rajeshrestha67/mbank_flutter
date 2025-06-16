import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CashbackApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackApiState.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/bloc/CashbackEvent.dart';
import 'package:mbank_app_flutter/ui/widgets/cashback/repository/CashbackRepository.dart';

class CashbackBloc extends Bloc<CashbackEvent, GlobalApiResponseState> {
  final CashbackRepository cashbackRepository;

  CashbackBloc({required this.cashbackRepository}) : super(const InitialState()) {
    on<GetCashbackEvent>(getCashback);
  }

  getCashback(CashbackEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is GetCashbackEvent) {
      emitter(const ApiLoadingState());
      var params = {
        "amount": event.cashbackPojo.amount,
        // "service": event.cashbackPojo.service,
        "serviceId": event.cashbackPojo.serviceId
      };

      try {
        ApiResult<CashbackApiResponse> cashbackResponse = await cashbackRepository.getCashback(params, null);
        cashbackResponse.when(
          success: (CashbackApiResponse cashbackApiResponse) async {
            emitter(CashbackApiSuccessState(data: cashbackApiResponse));
          },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}
