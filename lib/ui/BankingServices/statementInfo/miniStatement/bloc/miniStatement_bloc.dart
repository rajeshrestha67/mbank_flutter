import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/MiniStatementResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/MiniStatementRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/BankingServices/statementInfo/miniStatement/bloc/miniStatement_state.dart';


part 'miniStatement_event.dart';

String tag = "Mini Statement";

class MiniStatementBloc extends Bloc<MiniStatementEvent, GlobalApiResponseState> {
  final MiniStatementRepository miniStatementRepository;

  MiniStatementBloc({required this.miniStatementRepository}) : super(InitialState()) {
    on<FetchMiniStatement>(fetchMiniStatement);
  }

  void fetchMiniStatement(MiniStatementEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is FetchMiniStatement) {
      emitter(const ApiLoadingState());
      String? mPin = await SharedPreferenceManager.getMpin();
      AppLog.d(tag, mPin);
      try {
        var paramsArgs = {
          'account_number': event.selectedAccountNumber,
          'mPin': mPin,
        };

        ApiResult<MiniStatementResponse> apiResult = await miniStatementRepository.fetchMiniStatement(paramsArgs);
        apiResult.when(success: (MiniStatementResponse miniStatementResponse) async {
          emitter(MiniStatementSuccessState<MiniStatementResponse>(data: miniStatementResponse));
        }, failure: (AppException ex) async {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}
