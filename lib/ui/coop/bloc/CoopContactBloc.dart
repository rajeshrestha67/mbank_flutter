import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopContactResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactEvent.dart';

import '../../../network/base/ApiResult.dart';
import '../../../network/repository/CoopRepository.dart';
import '../../../support/ConfigConstants/AppConstants.dart';
mixin GetCoopContactBloc on Bloc<CoopContactEvent, ApiResponseState> {}
mixin CoopContactDetailBloc on Bloc<CoopContactEvent, ApiResponseState> {}


class CoopContactBloc extends Bloc<CoopContactEvent, ApiResponseState>
with GetCoopContactBloc,CoopContactDetailBloc
{
  final CoopRepository coopRepository;

  CoopContactBloc({required this.coopRepository})
      : super(ApiResponseState.loading("")) {
    on<CoopContactFetchEvent>(fetchCoopActivitiesDetail);
    on<CoopContactDetailEvent>(coopContactDetail);

  }

  void fetchCoopActivitiesDetail(
      CoopContactFetchEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading contact details"));
    try {
      ApiResult<CoopActivitiesDetails> apiResult =
          await coopRepository.fetchCoopActivityDetails();
      apiResult.when(
          success: (CoopActivitiesDetails coopActivitiesDetails) async {
        emitter(ApiResponseState.completed(coopActivitiesDetails.details));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

  void coopContactDetail(
      CoopContactDetailEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("loading..."));
    try {
      Map<String, String> params = {'client_id': AppConstants.clientId};
      ApiResult<CoopContactResponse> coopContactResponse =
      await coopRepository.coopContactDetails(params);
      coopContactResponse.when(
          success: (CoopContactResponse coopContactResponse) async {
            emitter(ApiResponseState.completed(coopContactResponse));
          }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
