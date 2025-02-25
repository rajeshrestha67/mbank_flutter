import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentEvent.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentState.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/repository/QrPaymentRepository.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/model/response/QrEtellerPaymentResponse.dart';

class QrPaymentBloc extends Bloc<QrPaymentEvent, GlobalApiResponseState> {
  final QrPaymentRepository repository;

  QrPaymentBloc({required this.repository}) : super(const InitialState()) {
    on<QrETellerPaymentEvent>(qrETellerPayment);
  }

  qrETellerPayment(QrETellerPaymentEvent event,
      Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());

    var params = {
      'mPin': event.mPin,
    };
    var bodyParams = {
      'merchantCode': event.qrETellerPaymentPojo.merchantCode,
      'accountNumber': event.qrETellerPaymentPojo.accountNumber,
      'amount': event.qrETellerPaymentPojo.amount,
      'remarks': event.qrETellerPaymentPojo.remarks
    };

    try {
      ApiResult<QrEtellerPaymentResponse> apiResult =
          await repository.qrETellerPayment(params, bodyParams);
      apiResult.when(
          success: (QrEtellerPaymentResponse qrETellerPaymentResponse) async {
        emitter(QrPaymentApiSuccessState<QrEtellerPaymentResponse>(
            data: qrETellerPaymentResponse));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (e) {
      emitter(ApiErrorState(exception: e));
    }
  }
}
