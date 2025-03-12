import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Landline/Bloc/LandlineEvent.dart';
import 'package:mbank_app_flutter/ui/services/Landline/Bloc/LandlineState.dart';
import 'package:mbank_app_flutter/ui/services/Landline/Bloc/Repository/LandlineRepository.dart';

class LandlineTopUpBloc extends Bloc<LandlineTopUpEvent,
    GlobalApiResponseState> {
  final LandlineTopUpRepository landlineTopUpRepository;

  LandlineTopUpBloc({required this.landlineTopUpRepository})
      : super(const InitialState()) {
    on<LandlineTopupRequest>(landLineTopUp);
  }

  landLineTopUp(LandlineTopUpEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is LandlineTopupRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'service_identifier': event.servicesIdentifier,
        'amount': event.amount,
        'account_number': event.accountNumber,
        'phone_number': event.mobileNumber,
        'mPin': event.mPin,
      };
      try {
        ApiResult<DefaultResponse> apiResult = await landlineTopUpRepository.landlineTopUp(params, null);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(LandLineTopUpApiSuccessState<DefaultResponse>(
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