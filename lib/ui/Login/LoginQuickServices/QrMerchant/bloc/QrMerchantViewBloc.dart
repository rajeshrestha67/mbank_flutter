import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/LoginQuickServices/QrMerchantResponse/QrMerchantListResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/QrMerchant/Repository/QrMerchantRepository.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/QrMerchant/bloc/QrMerchantState.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/QrMerchant/bloc/QrMerchantViewBlocEvent.dart';

class QrMerchantBloc extends Bloc<QrMerchantViewBlocEvent, GlobalApiResponseState> {
  final QrMerchantRepository qrMerchantRepository;

  QrMerchantBloc({required this.qrMerchantRepository}) : super(const InitialState()) {
    on<FetchAllQrMerchantDetailsEvent>(fetchAllQrMerchantLists);
  }

  void fetchAllQrMerchantLists(FetchAllQrMerchantDetailsEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());

    try {
      var params = {
        'pageNo': event.page,
        'merchantName': event.merchant,
      };
      ApiResult<QrMerchantListResponse> apiResult = await qrMerchantRepository.fetchQrMerchantDetails(params);
      apiResult.when(success: (QrMerchantListResponse qrMerchantResponse) async {
        emitter(QrMerchantState(data: qrMerchantResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
