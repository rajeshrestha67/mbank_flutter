import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/LoginQuickServices/QrMerchantResponse/QrMerchantListResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/QrMerchant/Repository/QrMerchantRepository.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/QrMerchant/bloc/QrMerchantViewBlocEvent.dart';


class QrMerchantBloc extends Bloc<QrMerchantViewBlocEvent, ApiResponseState> {
  final QrMerchantRepository qrMerchantRepository;

  QrMerchantBloc({required this.qrMerchantRepository})
      : super(ApiResponseState.loading("")) {
    on<FetchAllQrMerchantDetailsEvent>(fetchAllQrMerchantLists);
  }
  void fetchAllQrMerchantLists(
      FetchAllQrMerchantDetailsEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Loading Fetching Events"));
    try {
       var params={
        'pageNo': event.page,
        'merchantName' : event.merchant,
      };
      ApiResult<QrMerchantListResponse> apiResult =
      await qrMerchantRepository.fetchQrMerchantDetails(params);
      apiResult.when(success: (QrMerchantListResponse qrMerchantResponse) async {
        emitter(ApiResponseState.completed(qrMerchantResponse));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}