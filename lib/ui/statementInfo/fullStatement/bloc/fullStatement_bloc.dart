import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../network/apiResponse/FullStatementResponse.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../../../../network/base/ApiResult.dart';
import '../../../../network/repository/FullStatementRepository.dart';
import '../../../../support/exceptions/AppException.dart';
import '../../../../support/utils/SharedPreferenceManager.dart';
import '../../../../support/utils/extensions/AppLog.dart';

part 'fullStatement_event.dart';

String tag = "Full Statement";

class FullStatementBloc extends Bloc<FullStatementEvent, ApiResponseState> {
  final FullStatementRepository fullStatementRepository;

  FullStatementBloc({required this.fullStatementRepository})
      : super(ApiResponseState.loading('')) {
    on<FetchFullStatement>(fetchFullStatement);
  }

  void fetchFullStatement(
      FetchFullStatement event, Emitter<ApiResponseState> emitter) async{
    emitter(ApiResponseState.loading("loading FullStatement"));
    AppLog.e(tag, "Loading FullStatement");

    String? mPin = await SharedPreferenceManager.getMpin();
    AppLog.d(tag, mPin);
    AppLog.d(tag, event.fromDate.toString());
    AppLog.d(tag, event.toDate.toString());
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
        emitter(ApiResponseState.completed(fullStatementResponse));
      }, failure: (AppException ex) async {
        AppLog.e(tag, 'Error fetching FullStatement');
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }

}