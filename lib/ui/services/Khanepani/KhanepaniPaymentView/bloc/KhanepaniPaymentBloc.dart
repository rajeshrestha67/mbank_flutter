import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KhanepaniPaymentView/bloc/KhanepaniPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KhanepaniPaymentView/bloc/KhanepaniPaymentState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/KhanepaniPaymentView/bloc/Repository/KhanepaniPaymentRepository.dart';

class KhanepaniPaymentBloc extends Bloc<KhanepaniPaymentViewEvent,
    GlobalApiResponseState> {
  final KhanepaniPaymentRepository khanepaniPaymentRepository;

  KhanepaniPaymentBloc({required this.khanepaniPaymentRepository})
      : super(const InitialState()) {
    on<KhanepaniPaymentViewEventRequest>(khanepaniPayment);
  }

  khanepaniPayment(KhanepaniPaymentViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is KhanepaniPaymentViewEventRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'customer_code': event.customerCode,
        'counter': event.counter,
        'account_number': event.accountNumber,
        'mPin':event.mPin,
        'customer_code': event.customerCode
      };
      try {
        ApiResult<DefaultResponse> apiResult = await khanepaniPaymentRepository.khanepaniPayment(params, null);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(KhanepaniPaymentApiSuccessState<DefaultResponse>(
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