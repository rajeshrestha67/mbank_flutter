import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/CoopBranchRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/coopBranch/bloc/coopBranchState.dart';

part 'coopBranchEvent.dart';


class CoopBranchBloc extends Bloc<CoopBranchEvent, GlobalApiResponseState> {
  final CoopBranchRepository coopBranchRepository;

  CoopBranchBloc({required this.coopBranchRepository}) : super(const InitialState()) {
    on<CoopBranchDetailFetchEvent>(coopBranchDetailFetchEvent);
  }

  void coopBranchDetailFetchEvent(CoopBranchDetailFetchEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    AppLog.e('CoopBranchBloc', 'Loading State Coop Branch');
    try {
      Map<String, String> params = {'client': AppConstants.clientId};
      ApiResult<CoopBranchResponse> apiResult = await coopBranchRepository.fetchCoopBranchDetails(params);
      apiResult.when(success: (CoopBranchResponse coopBranchResponse) async {
        emitter(CoopBranchFetchSuccessState<CoopBranchResponse>(data: coopBranchResponse));
      }, failure: (AppException ex) async {
        AppLog.e('CoopBranchBloc', 'Error State Coop Branch');
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
