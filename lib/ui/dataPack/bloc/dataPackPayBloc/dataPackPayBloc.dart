import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPayResponse.dart';
import '../../../../network/base/ApiResponseState.dart';
import '../../../../network/base/ApiResult.dart';

import '../../../../network/repository/DataPackPayRepository.dart';
import '../../../../support/exceptions/AppException.dart';
import '../../../../support/utils/extensions/AppLog.dart';

part 'dataPackPayEvent.dart';


class DataPackPayBloc extends Bloc<DataPackPayEvent, ApiResponseState> {
  final DataPackPayRepository dataPackPayRepository;

  DataPackPayBloc({required this.dataPackPayRepository}) :
        super(ApiResponseState.loading("")) {
    on<FetchDataPackPayDetails>(fetchNcellDataPackPackage);
  }

  fetchNcellDataPackPackage(FetchDataPackPayDetails event,
      Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading('loading Data Pack Pay'));
    AppLog.e('DataPackPayBloc', 'Loading Data Pack Pay');
    var paramsArgs = {
      'service_identifier': event.serviceIdentifier,
      'account_number': event.accountNumber,
      'phone_number': event.mobileNumber,
      'amount': event.amount,
      'mPin': event.mPin,
    };
    var bodyParams = {
      'Result Message': event.resultMessage,
      'code': event.code,
      'category': event.category,
      'status': event.status,
    };
    try{
      ApiResult<DataPackPayResponse> apiResult = await dataPackPayRepository.fetchNcellDataPackPayDetails(paramsArgs, bodyParams);
      apiResult.when(success: (DataPackPayResponse dataPackPayResponse) async{
        emitter(ApiResponseState.completed(dataPackPayResponse));
        AppLog.e('DataPackPayBloc', 'Fetch Successfully');
      }, failure: (AppException ex) async{
        emitter(ApiResponseState.error(ex));
        AppLog.e('DataPackPayBloc', 'some went wrong \n $ex');
      });
    } on AppException catch (e){
      emitter(ApiResponseState.error(e));
      AppLog.e('DataPackPayBloc', 'some went wrong \n $e');
    }

  }

}