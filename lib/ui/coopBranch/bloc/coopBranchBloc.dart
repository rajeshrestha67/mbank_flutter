import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/CoopBranchResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';

import '../../../network/base/ApiResult.dart';
import '../../../network/repository/CoopBranchRepository.dart';
import '../../../support/exceptions/AppException.dart';
import '../../../support/utils/extensions/AppLog.dart';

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
    emitter(ApiResponseState.loading("Loading Forex Details"));
    AppLog.e('forexBloc', 'Loading State forex');
    try {
      ApiResult<CoopBranchResponse> apiResult =
      await coopBranchRepository.fetchCoopBranchDetails();
      apiResult.when(success: (CoopBranchResponse coopBranchResponse) async {
        AppLog.e('forexBloc', 'Complete State forex');
        emitter(ApiResponseState.completed(coopBranchResponse));
      }, failure: (AppException ex) async {
        AppLog.e('forexBloc', 'Error State forex');
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}