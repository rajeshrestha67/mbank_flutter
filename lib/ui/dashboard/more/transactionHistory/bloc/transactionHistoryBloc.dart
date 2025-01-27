import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponse.dart';
import 'package:mbank_app_flutter/network/repository/TransactionHistoryRepository.dart';

import '../../../../../network/base/ApiResponseState.dart';
import '../../../../../network/base/ApiResult.dart';
import '../../../../../support/exceptions/AppException.dart';
import '../../../../../support/utils/extensions/AppLog.dart';

part 'transactionHistoryEvent.dart';

class TransactionHistoryBloc extends Bloc<TransactionHistoryEvent, ApiResponseState> {
  final TransactionHistoryRepository transactionHistoryRepository;

  TransactionHistoryBloc({required this.transactionHistoryRepository})
      : super(ApiResponseState.loading("Loading....")) {
    on<FetchTransactionHistoryDetailEvent>(fetchTransactionHistoryDetailEvent);
  }

  fetchTransactionHistoryDetailEvent(FetchTransactionHistoryDetailEvent event, Emitter<ApiResponseState> emitter) async{
    emitter(ApiResponseState.loading("Loading Channel partner  Details"));
    AppLog.d('Transaction History Bloc', "Loading Details");
    try {
      var paramsArgs = {
        'pageNumber': event.page_no,
        'from_date': event.from_date,
        'to_date': event.to_date,
        'mPin': event.mPin,
      };

      ApiResult<TransactionHistoryResponse> apiResult = await transactionHistoryRepository.getTransactionHistory(paramsArgs);
      apiResult.when(success: (TransactionHistoryResponse transactionHistoryResponse) async{
        AppLog.i('Transaction History Bloc', 'Fetched Transaction History');
        emitter(ApiResponseState.completed(transactionHistoryResponse));
      },failure: (AppException ex) async {
        AppLog.e('Transaction History Bloc', 'Error Fetching Transaction History');
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
      AppLog.e('Transaction History Bloc', '$e');
    }
  }
}