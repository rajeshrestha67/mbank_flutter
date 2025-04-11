import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/ServiceCharge/Model/ServiceChargeResponse.dart';
import 'package:mbank_app_flutter/ui/services/ServiceCharge/bloc/Repository/ServiceChargeRepository.dart';
import 'package:mbank_app_flutter/ui/services/ServiceCharge/bloc/SerciceChargeState.dart';
import 'package:mbank_app_flutter/ui/services/ServiceCharge/bloc/ServiceChargeEvent.dart';

class ServiceChargeBloc extends Bloc<ServiceChargeEvent,
    GlobalApiResponseState> {
  final ServiceChargeRepository serviceChargeRepository;

  ServiceChargeBloc({required this.serviceChargeRepository})
      : super(const InitialState()) {
    on<ServiceChargeEventRequest>(serviceCharge);
  }

  serviceCharge(ServiceChargeEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is ServiceChargeEventRequest) {
      emitter(const ApiLoadingState());
      var params = {
        'amount': event.amount,
        'associatedId': event.id,
        "serviceChargeOf": event.serviceType
      };
      try {
        ApiResult<ServiceChargeResponse> apiResult = await serviceChargeRepository.getServiceCharge
          (params, null);
        apiResult.when(success: (ServiceChargeResponse response) async {
          emitter(ServiceChargeApiSuccessState<ServiceChargeResponse>(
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