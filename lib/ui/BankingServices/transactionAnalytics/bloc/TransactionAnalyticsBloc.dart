
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/TransactionAnalyticsResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/TransactionAnalyticsRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'TransactionAnalyticsEvent.dart';
part 'TransactionAnalyticsState.dart';

class TransactionAnalyticsBloc extends Bloc<TransactionAnalyticsEvent, GlobalApiResponseState>{
  final TransactionAnalyticsRepository transactionAnalyticsRepository;

  TransactionAnalyticsBloc({required this.transactionAnalyticsRepository}) : super(const InitialState()) {
    on<FetchTransactionAnalyticsDetails>(fetchTransactionAnalyticsDetails);
  }

  void fetchTransactionAnalyticsDetails(
      FetchTransactionAnalyticsDetails event, Emitter<GlobalApiResponseState> emitter) async{
    AppLog.i("Transaction Analytics Bloc", "Loading transaction analytics details");
    emitter(const ApiLoadingState());
    try {
      ApiResult<TransactionAnalyticsResponse> apiResult =
      await transactionAnalyticsRepository.fetchTransactionAnalytics();
      apiResult.when(
          success: (TransactionAnalyticsResponse transactionAnalyticsResponse) async {
            AppLog.i("Transaction Analytics Bloc", "${transactionAnalyticsResponse.details}");
            emitter(TransactionAnalyticsState(data:transactionAnalyticsResponse.details));
          }, failure: (AppException ex) async {
        AppLog.i("Transaction Analytics Bloc", "Error Fetching transaction analytics details");
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      AppLog.i("Transaction Analytics Bloc", "Error Fetching transaction analytics details");
      emitter(ApiErrorState(exception: ex));
    }
  }
}