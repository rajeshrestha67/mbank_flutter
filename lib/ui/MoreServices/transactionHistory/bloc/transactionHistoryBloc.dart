import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/transactionHistoryResponse/TransactionHistoryResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/Respository/TransactionHistoryRepository.dart';
import 'package:mbank_app_flutter/ui/MoreServices/transactionHistory/bloc/transactionHistoryState.dart';

import '../../../../../network/base/ApiResponseState.dart';
import '../../../../../network/base/ApiResult.dart';
import '../../../../../support/exceptions/AppException.dart';
import '../../../../../support/utils/extensions/AppLog.dart';

part 'transactionHistoryEvent.dart';

class TransactionHistoryBloc extends Bloc<TransactionHistoryEvent, GlobalApiResponseState> {
  final TransactionHistoryRepository transactionHistoryRepository;

  TransactionHistoryBloc({required this.transactionHistoryRepository})
      :  super(const InitialState()) {
    on<FetchTransactionHistoryDetailEvent>(fetchTransactionHistoryDetailEvent);
  }

  fetchTransactionHistoryDetailEvent(TransactionHistoryEvent event, Emitter<GlobalApiResponseState> emitter) async{
    if (event is FetchTransactionHistoryDetailEvent) {
      var paramsArgs = {
        'page_no': event.page_no,
        'from_date': event.from_date,
        'to_date': event.to_date,
        'mPin': event.mPin,
      };
      emitter(const ApiLoadingState());
      try {
        ApiResult<TransactionHistoryResponse> apiResult = await transactionHistoryRepository.getTransactionHistory(paramsArgs);
        apiResult.when(success: (TransactionHistoryResponse response) async{
          emitter(TransactionHistroySuccessState<TransactionHistoryResponse>(
            data: response, message: '',));
        },failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}