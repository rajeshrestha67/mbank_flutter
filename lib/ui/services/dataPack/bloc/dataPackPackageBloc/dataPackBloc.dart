import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/bloc/dataPackPackageBloc/dataPackState.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/model/DataPackHashResponse.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/model/DataPackPackageResponse.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/model/DataPackPayResponse.dart';
import 'package:mbank_app_flutter/ui/services/dataPack/repository/DataPackRepository.dart';

part 'dataPackEvent.dart';

class DataPackBloc extends Bloc<DataPackEvent, GlobalApiResponseState> {
  final DataPackRepository dataPackRepository;

  DataPackBloc({required this.dataPackRepository}) : super(const InitialState()) {
    on<DataPackPackageFetchEvent>(fetchDataPackPackage);
    on<DataPackPayEvent>(dataPackPayment);
  }

  void fetchDataPackPackage(DataPackPackageFetchEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    var paramsArgs = {
      'service_identifier': event.serviceIdentifier,
    };
    try {
      ApiResult<DataPackPackageResponse> apiResult = await dataPackRepository.fetchDataPackPackage(paramsArgs);
      apiResult.when(success: (DataPackPackageResponse dataPackPackageResponse) async {
        emitter(DataPackFetchPackagesSuccessState<DataPackPackageResponse>(data: dataPackPackageResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }

  dataPackPayment(DataPackPayEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    var paramsArgs = {
      'service_identifier': event.serviceIdentifier,
      'account_number': event.accountNumber,
      'phone_number': event.mobileNumber,
      'amount': event.amount,
      'mPin': event.mPin,
    };

    Map<String, dynamic> body = event.hashResponse.toJson();
    body["code"] = event.code;
    body["category"] = event.category;

    try {
      ApiResult<DataPackPayResponse> apiResult = await dataPackRepository.dataPackPay(paramsArgs, body);
      apiResult.when(success: (DataPackPayResponse dataPackPayResponse) async {
        emitter(DataPackPaymentSuccessState<DataPackPayResponse>(data: dataPackPayResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
