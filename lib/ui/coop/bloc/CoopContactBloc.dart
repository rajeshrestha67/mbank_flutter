import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopActivitiesDetails.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactEvent.dart';
import 'package:mbank_app_flutter/ui/coop/bloc/CoopContactState.dart';

import '../../../network/base/ApiResult.dart';
import '../../../network/repository/CoopRepository.dart';

//using ApiResponse class as State
class CoopContactBloc extends Bloc<CoopContactEvent, ApiResponseState> {
  final CoopRepository coopRepository;

  CoopContactBloc({required this.coopRepository})
      : super(ApiResponseState.loading("")) {
    on<CoopContactFetchEvent>(fetchCoopActivitiesDetail);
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
}
