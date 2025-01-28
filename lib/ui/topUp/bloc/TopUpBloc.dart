import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/MobileTopUpRepository.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';

import '../../../network/apiResponse/CategoryResponse.dart';
import '../../../support/exceptions/AppException.dart';
import 'TopUpEvent.dart';

class TopUpBloc extends Bloc<TopUpEvent, ApiResponseState> {
  final MobileTopUpRepository mobileTopUpRepository;

  TopUpBloc({required this.mobileTopUpRepository})
      : super(ApiResponseState.loading('')) {
    on<TopupRequest>(topUp);
  }

  topUp(TopUpEvent event, Emitter<ApiResponseState> emitter) async {
    if (event is TopupRequest) {
      emitter(ApiResponseState.loading("loading..."));
      var topUpParams = {
        'service_identifier': event.servicesIdentifier,
        'amount': event.amount,
        'account_number': event.accountNumber,
        'phone_number': event.mobileNumber,
        'mPin': event.mPin,
      };
      try {
        ApiResult<TopUpResponse> topUpResponse =
            await mobileTopUpRepository.topUp(topUpParams, null);
        topUpResponse.when(
          success: (TopUpResponse topUpResponse) async {
            emitter(ApiResponseState.completed(topUpResponse));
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
