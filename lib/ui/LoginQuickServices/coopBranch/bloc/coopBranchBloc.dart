import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/CoopBranchRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';



part 'coopBranchEvent.dart';
part 'coopBranchState.dart';

class CoopBranchBloc extends Bloc<CoopBranchEvent, ApiResponseState>{
  final CoopBranchRepository coopBranchRepository;
  CoopBranchBloc({required this.coopBranchRepository})
      : super(ApiResponseState.loading('')) {
    on<CoopBranchDetailFetchEvent>(coopBranchDetailFetchEvent);
  }

  void coopBranchDetailFetchEvent(
      CoopBranchDetailFetchEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Loading Coop Branch  Details"));
    AppLog.e('CoopBranchBloc', 'Loading State Coop Branch');
    try {
      Map<String, String>params={
        'client':AppConstants.clientId
      };
      ApiResult<CoopBranchResponse> apiResult =
      await coopBranchRepository.fetchCoopBranchDetails(params);
      apiResult.when(success: (CoopBranchResponse coopBranchResponse) async {
        AppLog.e('CoopBranchBloc', 'Complete State Coop Branch');
        emitter(ApiResponseState.completed(coopBranchResponse));
      }, failure: (AppException ex) async {
        AppLog.e('CoopBranchBloc', 'Error State Coop Branch');
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}