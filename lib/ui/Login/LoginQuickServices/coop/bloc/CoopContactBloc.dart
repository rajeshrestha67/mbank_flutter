import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopContactResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/CoopRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coop/bloc/CoopContactEvent.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coop/bloc/CoopContactState.dart';

class CoopContactBloc extends Bloc<CoopContactEvent, GlobalApiResponseState> {
  final CoopRepository coopRepository;

  CoopContactBloc({required this.coopRepository}) : super(const InitialState()) {
    //on<CoopContactFetchEvent>(fetchCoopActivitiesDetail);
    on<CoopContactDetailEvent>(coopContactDetail);
  }

  /*void fetchCoopActivitiesDetail(CoopContactFetchEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      ApiResult<CoopActivitiesDetails> apiResult = await coopRepository.fetchCoopActivityDetails();
      apiResult.when(success: (CoopActivitiesDetails coopActivitiesDetails) async {
        emitter(ApiResponseState.completed(coopActivitiesDetails.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }*/

  void coopContactDetail(CoopContactDetailEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    try {
      ApiResult<CoopContactResponse> coopContactResponse = await coopRepository.coopContactDetails();
      coopContactResponse.when(success: (CoopContactResponse coopContactResponse) async {
        emitter(CoopContactDetailSuccessState(data: coopContactResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
