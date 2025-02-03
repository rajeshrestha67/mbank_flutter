import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/RecentTransactionApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/recentTransaction/repository/RecentTransactionRepository.dart';

import 'RecentTransactionEvent.dart';

class RecentTransactionBloc
    extends Bloc<RecentTransactionEvent, ApiResponseState> {
  final RecentTransactionRepository recentTransactionRepository;

  RecentTransactionBloc({required this.recentTransactionRepository})
      : super(ApiResponseState.loading('')) {
    on<FetchRecentTransaction>(recentTransactionByService);
  }

  recentTransactionByService(
      FetchRecentTransaction event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading('loading...'));
    var params = {
      'serviceOf': event.recentTransactionPojo.serviceOf,
    };

    if(event.recentTransactionPojo.associatedId!= null){
      params['associatedId'] = event.recentTransactionPojo.associatedId.toString();
    }

    if (event.recentTransactionPojo.categoryId != null) {
      params['serviceCategoryId'] = event.recentTransactionPojo.categoryId.toString();
    }

    try {
      ApiResult<RecentTransactionApiResponse> recentTransactionApiResponse =
          await recentTransactionRepository.fetchRecentTransaction(params);
      recentTransactionApiResponse.when(
        success:
            (RecentTransactionApiResponse recentTransactionResponse) async {
          emitter(ApiResponseState.completed(recentTransactionResponse.details));
        },
        failure: (AppException ex) async {
          emitter(ApiResponseState.error(ex));
        },
      );
    } on AppException catch (error) {}
  }
}
