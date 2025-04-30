import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/dashboard/Notification/Bloc/NotificationEvent.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/Model/CableCarDetails/CableCarResponse.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarEvent.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/CableCarState.dart';
import 'package:mbank_app_flutter/ui/services/CableCar/bloc/Repository/CableCarRepository.dart';

class CableCarBloc extends Bloc<CableCarEvent,
    GlobalApiResponseState> {
  final CableCarRepository cableCarRepository;

  CableCarBloc({required this.cableCarRepository})
      : super(const InitialState()) {
    on<FetechCableCarDetailEvent>(CableCarDetails);
  }

  CableCarDetails(CableCarEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetechCableCarDetailEvent) {
      var param = {
        "service_identifier": event.serviceIdentifier,
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<CableCarResponse> apiResult = await cableCarRepository.getCableCarDetails(param, null);
        apiResult.when(success: (CableCarResponse response) async {
          emitter(CableCarDetailsApiSuccessState<CableCarResponse>(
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