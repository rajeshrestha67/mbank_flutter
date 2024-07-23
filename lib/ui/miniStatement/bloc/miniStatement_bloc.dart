import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/MiniStatementResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/MiniStatementRepository.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

import '../../../support/exceptions/AppException.dart';

part 'miniStatement_event.dart';

String tag = "Mini Statement";

class MiniStatementBloc extends Bloc<MiniStatementEvent, ApiResponseState>{
  final MiniStatementRepository miniStatementRepository;

  MiniStatementBloc({required this.miniStatementRepository}) : super(ApiResponseState.loading('')){
    on<FetchMiniStatement>(fetchMiniStatement);
  }

  void fetchMiniStatement(
  FetchMiniStatement event, Emitter<ApiResponseState> emitter) async{
    emitter(ApiResponseState.loading("loading Mini Statement"));
    AppLog.e(tag, "Loading Mini Statement");

    String? mPin = await SharedPreferenceManager.getMpin();
    AppLog.d(tag, mPin);
    try{
      var paramsArgs = {
        'account_number': event.selectedAccountNumber,
        'mPin': mPin,
      };

      ApiResult<MiniStatementResponse> apiResult = await miniStatementRepository.fetchMiniStatement(paramsArgs);
      apiResult.when(success: (MiniStatementResponse miniStatementResponse) async {
        AppLog.e(tag, 'Complete fetching MiniStatement');
        emitter(ApiResponseState.completed(miniStatementResponse));
      }, failure: (AppException ex) async {
        AppLog.e(tag, 'Error fetching MiniStatement');
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}