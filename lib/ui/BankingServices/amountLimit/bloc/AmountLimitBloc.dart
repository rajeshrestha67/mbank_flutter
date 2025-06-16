import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/LimitResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AmountLimitRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/bloc/AmountLimitEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/amountLimit/bloc/AmountLimitState.dart';

class AmountLimitBloc extends Bloc<AmountLimitEvent, GlobalApiResponseState> {
  final AmountLimitRepository amountLimitRepository;

  AmountLimitBloc({required this.amountLimitRepository}) : super(const InitialState()) {
    on<AmountLimitRequest>(getAmountRequest);
  }

  getAmountRequest(AmountLimitRequest event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    var limitParam = {
      'profileType': event.profileTypes,
      'accountNumber': event.accountNumber,
    };
    try {
      ApiResult<LimitResponse> limitResponse = await amountLimitRepository.getLimit(limitParam);
      limitResponse.when(success: (LimitResponse limitResponse) async {
        emitter(AmountLimitSuccessState(data: limitResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
