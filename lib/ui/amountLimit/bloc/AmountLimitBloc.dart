import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/AmountLimitRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/ui/amountLimit/bloc/AmountLimitEvent.dart';

import '../../../network/apiResponse/LimitResponse.dart';
import '../../../network/base/ApiResult.dart';
import '../../../support/exceptions/AppException.dart';

class AmountLimitBloc extends Bloc<AmountLimitEvent, ApiResponseState> {
  final AmountLimitRepository amountLimitRepository;

  AmountLimitBloc({required this.amountLimitRepository})
      : super(ApiResponseState.loading("")) {
    on<AmountLimitRequest>(getAmountRequest);
  }

  getAmountRequest(
      AmountLimitRequest event,Emitter<ApiResponseState>emitter)async{
    emitter(ApiResponseState.loading("loading..."));
    var limitParam={
      'profileType': event.profileTypes,
      'accountNumber': event.accountNumber,
    };
    try {
      ApiResult<LimitResponse> limitResponse =
      await amountLimitRepository.getLimit(limitParam);
      limitResponse.when(
          success: (LimitResponse limitResponse) async {
            emitter(ApiResponseState.completed(limitResponse));
          }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }

  }
}
