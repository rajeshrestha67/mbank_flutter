import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/FullStatementResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/FullStatementRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/fullStatement/bloc/fullStatement_state.dart';

part 'fullStatement_event.dart';

String tag = "Full Statement";

class FullStatementBloc extends Bloc<FullStatementEvent, GlobalApiResponseState> {
  final FullStatementRepository fullStatementRepository;

  FullStatementBloc({required this.fullStatementRepository})
      : super(const InitialState()) {
    on<FetchFullStatement>(fetchFullStatement);
  }

  void fetchFullStatement(FullStatementEvent event, Emitter<GlobalApiResponseState> emitter) async{
    if(event is FetchFullStatement){
      emitter(const ApiLoadingState());

      String? mPin = await SharedPreferenceManager.getMpin();
      try{
        var paramsArgs = {
          'accountNumber': event.selectedAccountNumber,
          'fromDate': event.fromDate,
          'toDate': event.toDate,
          'mPin': mPin,
          'pdf': true,
        };
        ApiResult<FullStatementResponse> apiResult = await fullStatementRepository.fetchFullStatement(paramsArgs);
        apiResult.when(success: (FullStatementResponse fullStatementResponse) async {
          AppLog.e(tag, 'Complete fetching FullStatement');
          emitter(FullStatementSuccessState<FullStatementResponse>(data: fullStatementResponse));
        }, failure: (AppException ex) async {
          AppLog.e(tag, 'Error fetching FullStatement');
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }

  }

}