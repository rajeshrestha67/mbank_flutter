import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/ui/qrScan/qrPaymentView/bloc/QrPaymentEvent.dart';

class QrPaymentBloc extends Bloc<QrPaymentEvent, ApiResponseState> {
  QrPaymentBloc(super.initialState);

}