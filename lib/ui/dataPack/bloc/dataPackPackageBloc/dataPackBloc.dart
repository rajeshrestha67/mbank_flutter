import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPackageResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/DataPackRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

import '../../../../network/apiResponse/dataPack/DataPackPayResponse.dart';

part 'dataPackEvent.dart';

class DataPackBloc extends Bloc<DataPackEvent, ApiResponseState> {
  final DataPackRepository dataPackRepository;

  DataPackBloc({required this.dataPackRepository}) :
        super(ApiResponseState.loading("")) {
    on<FetchDataPackPackage>(fetchDataPackPackage);
    on<FetchDataPackPayDetails>(fetchDataPackPayDetail);
  }

  void fetchDataPackPackage(FetchDataPackPackage event,
      Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading('loading data package'));
    AppLog.e('DataPackBloc', 'Loading Data Pack Package');
    var paramsArgs = {
      'service_identifier': event.serviceIdentifier,
    };
    try{
      ApiResult<DataPackPackageResponse> apiResult = await dataPackRepository.fetchDataPackPackage(paramsArgs);
      apiResult.when(success: (DataPackPackageResponse dataPackPackageResponse) async{
        emitter(ApiResponseState.completed(dataPackPackageResponse));
        AppLog.e('DataPackBloc', 'Fetch Successfully');
      }, failure: (AppException ex) async{
        emitter(ApiResponseState.error(ex));
        AppLog.e('DataPackBloc', 'some went wrong \n $ex');
      });
    } on AppException catch (e){
      emitter(ApiResponseState.error(e));
      AppLog.e('DataPackBloc', 'some went wrong \n $e');
    }

  }

   fetchDataPackPayDetail(FetchDataPackPayDetails event,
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
      ApiResult<DataPackPayResponse> apiResult = await dataPackRepository.fetchDataPackPayDetails(paramsArgs, bodyParams);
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