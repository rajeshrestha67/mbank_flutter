import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/configs/Strings.dart';
import 'package:mbank_app_flutter/network/apiResponse/TopUpResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/MobileTopUpRepository.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';

import '../../../network/apiResponse/CategoryResponse.dart';
import 'TopUpEvent.dart';

class TopUpBloc extends Bloc<TopUpEvent,ApiResponseState>{
  final MobileTopUpRepository mobileTopUpRepository;

  TopUpBloc({required this.mobileTopUpRepository}):super(ApiResponseState.loading('')){
    on<RequestTopUp>(fetchTopUp);
  }

  fetchTopUp(RequestTopUp event,Emitter<ApiResponseState> emitter)async {
    if (event is RequestTopUp) {
      emitter(ApiResponseState.loading("loading..."));
      var topUpParams = {
        'service_identifier': event.services,
        'amount': event.amount,
        'account_number': '001appdemoaccount',
        'phone_number': event.mobileNumber,
        'mPin': '2287',
      };
      try {
        final topUpResponse = await mobileTopUpRepository.TopUp(topUpParams);
        if (topUpResponse != null) {
          emitter(ApiResponseState.completed(topUpResponse));
        } else {
          emitter(ApiResponseState.error(Strings.pleaseTryAgain));
        }
      } catch (e) {
        emitter(ApiResponseState.error("error"));
      }
    }
  }
}