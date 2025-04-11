
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/TransactionAnalyticsResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/TransactionAnalyticsRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'TransactionAnalyticsEvent.dart';
part 'TransactionAnalyticsState.dart';

class TransactionAnalyticsBloc extends Bloc<TransactionAnalyticsEvent, ApiResponseState>{
  final TransactionAnalyticsRepository transactionAnalyticsRepository;

  TransactionAnalyticsBloc({required this.transactionAnalyticsRepository}) : super(ApiResponseState.loading('')){
    on<FetchTransactionAnalyticsDetails>(fetchTransactionAnalyticsDetails);
  }

  void fetchTransactionAnalyticsDetails(
      FetchTransactionAnalyticsDetails event, Emitter<ApiResponseState> emitter) async{
    AppLog.i("Transaction Analytics Bloc", "Loading transaction analytics details");
    emitter(ApiResponseState.loading("loading Transaction Analytics details"));
    try {
      ApiResult<TransactionAnalyticsResponse> apiResult =
      await transactionAnalyticsRepository.fetchTransactionAnalytics();
      apiResult.when(
          success: (TransactionAnalyticsResponse transactionAnalyticsResponse) async {
            AppLog.i("Transaction Analytics Bloc", "${transactionAnalyticsResponse.details}");
            emitter(ApiResponseState.completed(transactionAnalyticsResponse.details));
          }, failure: (AppException ex) async {
        AppLog.i("Transaction Analytics Bloc", "Error Fetching transaction analytics details");
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      AppLog.i("Transaction Analytics Bloc", "Error Fetching transaction analytics details");
      emitter(ApiResponseState.error(e));
    }
  }
}