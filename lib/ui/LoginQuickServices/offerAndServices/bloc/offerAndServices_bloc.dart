import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OfferAndServicesResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/OfferAndServicesRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';

import '../../../../support/exceptions/AppException.dart';
import '../../../../support/utils/extensions/AppLog.dart';

part 'offerAndServices_event.dart';

String tag = "OfferAndServicesBloc";

class OfferAndServicesBloc extends Bloc<OfferAndServicesEvent, ApiResponseState>{
  final OfferAndServicesRepository offerAndServicesRepository;

  OfferAndServicesBloc({required this.offerAndServicesRepository}) : super(ApiResponseState.loading("")){
    on<FetchOfferAndServicesDetails>(fetchOfferAndServicesDetails);
  }

  void fetchOfferAndServicesDetails(FetchOfferAndServicesDetails event, Emitter<ApiResponseState> emitter) async{
    AppLog.i(tag, "Loading Offer And Services Details");
    emitter(ApiResponseState.loading("Loading Offer and Services details"));

    var paramsArgs = {
      'type': "offerAndServices",
    };
    var headersArgs = {
      'client': AppConstants.clientId,
    };
    AppLog.i(tag, "client id = $headersArgs");
    try{
      ApiResult<OfferAndServicesResponse> apiResult = await offerAndServicesRepository.fetchOfferAndServicesDetails(paramsArgs, headersArgs);
      apiResult.when(
          success: (OfferAndServicesResponse offerAndServicesResponse) async {
            AppLog.i(tag, "$offerAndServicesResponse");
            emitter(ApiResponseState.completed(offerAndServicesResponse));
          }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Offer And Services Details");
        emitter(ApiResponseState.error(ex));
      });

    }on AppException catch (e) {
      AppLog.i(tag, "Error Fetching Offer and Services details");
      emitter(ApiResponseState.error(e));
    }

  }

}