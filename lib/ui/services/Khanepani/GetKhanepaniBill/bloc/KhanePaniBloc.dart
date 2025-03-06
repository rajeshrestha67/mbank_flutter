import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/Model/KhanepaniBillResponse.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniEvent.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/KhanepaniState.dart';
import 'package:mbank_app_flutter/ui/services/Khanepani/GetKhanepaniBill/bloc/Repository/KhanepaniRepository.dart';

class KhanepaniBloc extends Bloc<KhanepaniViewEvent,
    GlobalApiResponseState> {
  final KhanepaniRepository khanepaniRepository;

  KhanepaniBloc({required this.khanepaniRepository})
      : super(const InitialState()) {
    on<KhanepaniViewEventRequest>(khanepaniBill);
  }

  khanepaniBill(KhanepaniViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is KhanepaniViewEventRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'customer_code': event.customerCode,
        'counter': event.counter,
        'month_id': event.monthId,
      };
      try {
        ApiResult<KhanepaniBillResponse> apiResult = await khanepaniRepository.khanePaniBill(params, null);
        apiResult.when(success: (KhanepaniBillResponse response) async {
          emitter(KhanepaniBillApiSuccessState<KhanepaniBillResponse>(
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