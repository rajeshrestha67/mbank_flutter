import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/MobileTopUpRepository.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/ui/topUp/bloc/TopUpState.dart';

import '../../../network/apiResponse/CategoryResponse.dart';
import '../../../support/exceptions/AppException.dart';
import 'TopUpEvent.dart';

class TopUpBloc extends Bloc<TopUpEvent, GlobalApiResponseState> {
  final MobileTopUpRepository mobileTopUpRepository;

  TopUpBloc({required this.mobileTopUpRepository}) : super(const InitialState()) {
    on<TopupRequest>(topUp);
  }

  topUp(TopUpEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is TopupRequest) {
      emitter(const ApiLoadingState());
      var topUpParams = {
        'service_identifier': event.servicesIdentifier,
        'amount': event.amount,
        'account_number': event.accountNumber,
        'phone_number': event.mobileNumber,
        'mPin': event.mPin,
      };
      try {
        ApiResult<TopUpResponse> topUpResponse = await mobileTopUpRepository.topUp(topUpParams, null);
        topUpResponse.when(
          success: (TopUpResponse topUpResponse) async {
            emitter(TopUpPaymentSuccessState(data: topUpResponse));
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
