import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/OfferAndServicesResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/OfferAndServicesRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/offerAndServices/bloc/OfferAndServiceState.dart';

part 'offerAndServices_event.dart';

String tag = "OfferAndServicesBloc";

class OfferAndServicesBloc extends Bloc<OfferAndServicesEvent, GlobalApiResponseState> {
  final OfferAndServicesRepository offerAndServicesRepository;

  OfferAndServicesBloc({required this.offerAndServicesRepository}) : super(const InitialState()) {
    on<FetchOfferAndServicesDetails>(fetchOfferAndServicesDetails);
  }

  void fetchOfferAndServicesDetails(FetchOfferAndServicesDetails event, Emitter<GlobalApiResponseState> emitter) async {
    AppLog.i(tag, "Loading Offer And Services Details");
    emitter(const ApiLoadingState());
    var paramsArgs = {
      'type': "offerAndServices",
    };
    var headersArgs = {
      'client': AppConstants.clientId,
    };
    AppLog.i(tag, "client id = $headersArgs");
    try {
      ApiResult<OfferAndServicesResponse> apiResult = await offerAndServicesRepository.fetchOfferAndServicesDetails(paramsArgs, headersArgs);
      apiResult.when(success: (OfferAndServicesResponse offerAndServicesResponse) async {
        AppLog.i(tag, "$offerAndServicesResponse");
        emitter(OfferAndServiceState(data: offerAndServicesResponse));
      }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Offer And Services Details");
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      AppLog.i(tag, "Error Fetching Offer and Services details");
      emitter(ApiErrorState(exception: ex));
    }
  }
}
