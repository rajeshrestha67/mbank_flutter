import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/SharedPreferenceManager.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/bloc/share_event.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/bloc/share_state.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareDetails.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/model/ShareResponse.dart';
import 'package:mbank_app_flutter/ui/MoreServices/profileDetails/view/share/repository/ShareRepository.dart';

class ShareBloc extends Bloc<ShareEvent, GlobalApiResponseState> {
  final ShareRepository repository;

  ShareBloc({required this.repository}) : super(const InitialState()) {
    on<FetchShareDetailEvent>(fetchShareDetail);
  }

  fetchShareDetail(FetchShareDetailEvent event, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());


    try {

      ///load from db
      List<ShareDetails> shareDetailList = await repository.getShareDetailsFromDB();
      emitter(ShareApiSuccessState(data: shareDetailList));

      AppLog.i("Share bloc", "share details from DB: ${jsonEncode(shareDetailList)}");

      ///network request
      String? mPin = await SharedPreferenceManager.getMpin();

      var params = {
        'accountNumber': event.accountNumber,
        'mPin': mPin,
      };

      ApiResult<ShareResponse> apiResult = await repository.getShareDetails(params);
      apiResult.when(success: (ShareResponse response) async {
        emitter(ShareApiSuccessState(data: response.details));
      }, failure: (AppException ex) async {
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      emitter(ApiErrorState(exception: ex));
    }
  }
}
