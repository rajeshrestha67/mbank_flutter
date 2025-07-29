import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/bloc/changeMpinEvent.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/bloc/changeMpinState.dart';
import 'package:mbank_app_flutter/ui/MoreServices/change_mPin/bloc/repository/changeMpinRespository.dart';

class ChangeMpinBloc extends Bloc<ChangeMpinEvent,
    GlobalApiResponseState> {
  final ChangeMpinRepository changeMpinRepository;

  ChangeMpinBloc({required this.changeMpinRepository})
      : super(const InitialState()) {
    on<ChangeMpinEventRequest>(changeMpin);
  }

  changeMpin(ChangeMpinEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is ChangeMpinEventRequest) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<DefaultResponse> apiResult = await changeMpinRepository.changeMpin(event.params, null);
        apiResult.when(success: (DefaultResponse response) async {
          emitter(ChangeMpinApiSuccessState<DefaultResponse>(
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