import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/bloc/RecentTransactionState.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/repository/RecentTransactionRepository.dart';

import 'RecentTransactionEvent.dart';

class RecentTransactionBloc
    extends Bloc<RecentTransactionEvent, GlobalApiResponseState> {
  final RecentTransactionRepository recentTransactionRepository;

  RecentTransactionBloc({required this.recentTransactionRepository})
      : super(const InitialState()) {
    on<FetchRecentTransaction>(recentTransactionByService);
  }

  recentTransactionByService(
      FetchRecentTransaction event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    var params = {
      'serviceOf': event.recentTransactionPojo.serviceOf,
    };

    if(event.recentTransactionPojo.associatedId!= null){
      params['associatedId'] = event.recentTransactionPojo.associatedId.toString();
    }

    // if (event.recentTransactionPojo.categoryId != null) {
    //   params['serviceCategoryId'] = event.recentTransactionPojo.categoryId.toString();
    // }

    try {
      ApiResult<RecentTransactionApiResponse> apiResult = await recentTransactionRepository.fetchRecentTransaction(params);
      apiResult.when(success: (RecentTransactionApiResponse response) async {
        emitter(RecentTransactionApiSuccessState<RecentTransactionApiResponse>(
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