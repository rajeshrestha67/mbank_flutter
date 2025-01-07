import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/dataPack/DataPackPackageResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/DataPackPackageRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'dataPackPackageEvent.dart';

class DataPackPackageBloc extends Bloc<DataPackPackageEvent, ApiResponseState> {
  final DataPackPackageRepository dataPackPackageRepository;

  DataPackPackageBloc({required this.dataPackPackageRepository}) :
        super(ApiResponseState.loading("")) {
    on<FetchDataPackPackage>(fetchDataPackPackage);
  }

  void fetchDataPackPackage(FetchDataPackPackage event,
      Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading('loading data package'));
    AppLog.e('DataPackBloc', 'Loading Data Pack Package');
    var paramsArgs = {
      'service_identifier': event.serviceIdentifier,
    };
    try{
      ApiResult<DataPackPackageResponse> apiResult = await dataPackPackageRepository.fetchDataPackPackage(paramsArgs);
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

}