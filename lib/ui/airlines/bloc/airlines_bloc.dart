import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_event.dart';
import 'package:mbank_app_flutter/ui/airlines/bloc/airlines_state.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesLocationsResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/model/AirlinesNationalityResponse.dart';
import 'package:mbank_app_flutter/ui/airlines/repository/AirlinesRepository.dart';
import 'package:meta/meta.dart';

class AirlinesBloc extends Bloc<AirlinesEvent, GlobalApiResponseState> {
  final AirlinesRepository repository;

  AirlinesBloc({required this.repository}) : super(const InitialState()) {
    on<FetchAirlinesNationalityEvent>(fetchAirlinesNationality);
    on<FetchAirlinesLocationEvent>(fetchAirlinesLocations);
  }

  fetchAirlinesNationality(AirlinesEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FetchAirlinesNationalityEvent) {
      emitter(const ApiLoadingState());
      try {
        ApiResult<AirlinesNationalityResponse> airlinesNationalityResponse = await repository.getAirlinesNationality();
        airlinesNationalityResponse.when(
          success: (AirlinesNationalityResponse response) async {
            emitter(AirlinesNationalityApiSuccessState(data: response));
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

  fetchAirlinesLocations(AirlinesEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FetchAirlinesLocationEvent) {
      // emitter(const ApiLoadingState());
      try {
        ApiResult<AirlinesLocationsResponse> airlinesLocationsResponse = await repository.getAirlinesLocations();
        airlinesLocationsResponse.when(
          success: (AirlinesLocationsResponse response) async {
            emitter(AirlinesLocationApiSuccessState(data: response));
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
