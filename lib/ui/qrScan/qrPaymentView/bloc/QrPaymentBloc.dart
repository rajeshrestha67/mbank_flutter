import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/OtpRequestResponse/OtpRequestResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentState.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/repository/QrPaymentRepository.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QPayMerchantDetailResponse.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QrEtellerPaymentResponse.dart';

class QrPaymentBloc extends Bloc<QrPaymentEvent, GlobalApiResponseState> {
  final QrPaymentRepository repository;

  QrPaymentBloc({required this.repository}) : super(const InitialState()) {
    on<QrETellerPaymentEvent>(qrETellerPayment);
    on<QrPaymentDetailsFetchEvent>(fetchQPayMerchantDetails);
    on<CheckOtpRequiredEvent>(checkOtpRequired);
    on<qPayMerchantPaymentEvent>(qPayMerchantPayment);
  }

  qrETellerPayment(QrETellerPaymentEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());

    var params = {
      'mPin': event.mPin,
      'otp': event.qrETellerPaymentPojo.otp
    };
    var bodyParams = {
      'merchantCode': event.qrETellerPaymentPojo.merchantCode,
      'accountNumber': event.qrETellerPaymentPojo.accountNumber,
      'amount': event.qrETellerPaymentPojo.amount,
      'remarks': event.qrETellerPaymentPojo.remarks,
    };

    try {
      ApiResult<QrEtellerPaymentResponse> apiResult = await repository.qrETellerPayment(params, bodyParams);
      apiResult.when(success: (QrEtellerPaymentResponse qrETellerPaymentResponse) async {
        emitter(QrETellerApiSuccessState<QrEtellerPaymentResponse>(data: qrETellerPaymentResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (e) {
      emitter(ApiErrorState(exception: e));
    }
  }
  qPayMerchantPayment(qPayMerchantPaymentEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());

    var params = {
      'mPin': event.mPin,
      'pay_load': event.qrETellerPaymentPojo.merchantCode,
      'account_number': event.qrETellerPaymentPojo.accountNumber,
      'amount': event.qrETellerPaymentPojo.amount,
      'remarks': event.qrETellerPaymentPojo.remarks,
    };

    try {
      ApiResult<DefaultResponse> apiResult = await repository.qPayMerchantPayment(params, null);
      apiResult.when(success: (DefaultResponse response) async {
        emitter(QrPaymentApiSuccessState<DefaultResponse>(data: response));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (e) {
      emitter(ApiErrorState(exception: e));
    }
  }

  fetchQPayMerchantDetails(QrPaymentDetailsFetchEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());

    var bodyParams = {'pay_load': event.qrPayload};

    AppLog.i("QRPaymentBloc", "data: $bodyParams");
    try {
      ApiResult<QPayMerchantDetailResponse> apiResult = await repository.getQPayMerchantDetails(bodyParams, null);
      apiResult.when(success: (QPayMerchantDetailResponse qPayMerchantDetailResponse) async {
        emitter(QPayDetailFetchApiSuccessState<QPayMerchantDetailResponse>(data: qPayMerchantDetailResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (e) {
      emitter(ApiErrorState(exception: e));
    }
  }


  void checkOtpRequired(CheckOtpRequiredEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    var params = {
      "serviceInfoType": event.otpRequestPojo.serviceInfo,
      "associatedId": event.otpRequestPojo.associatedID,
      "amount": event.otpRequestPojo.amount,
      "coop": event.otpRequestPojo.isCoop
    };

    try {
      ApiResult<OtpRequestResponse> otpRequestResponse = await repository.isOtpRequired(params);
      otpRequestResponse.when(success: (OtpRequestResponse response) async {
        emitter(QPayCheckOtpSuccessState<OtpRequestResponse>(data: response));
      }, failure: (AppException ex) {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
