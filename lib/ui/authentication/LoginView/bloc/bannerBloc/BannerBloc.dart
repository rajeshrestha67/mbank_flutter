import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';

import '../../../../../network/base/ApiResponseState.dart';
import '../../../../../network/base/ApiResult.dart';
import '../../../../../network/repository/BankBannerRepository.dart';
import '../../../../../support/ConfigConstants/AppConstants.dart';
import '../../../../../support/utils/extensions/AppLog.dart';
import 'BannerEvent.dart';

class BannerBloc extends Bloc<BannerEvent, ApiResponseState> {
  final BankBannerRepository bankBannerRepository;

  BannerBloc({required this.bankBannerRepository})
      : super(ApiResponseState.loading('')) {
    on<BannerFetchEvent>(fetchBankBanner);
  }

  void fetchBankBanner(
    BannerFetchEvent bankBannerFetchEvent,
    Emitter<ApiResponseState> emitter,
  ) async {
    emitter(ApiResponseState.loading(''));
    // final response = await bankBannerRepository.getBankBanner();
    //emitter(BannerFetchedState(bannerResponse: response));

    final queryParams = <String, String>{"type": "LoginScreenImage"};

    final headers = <String, String>{
      "client": AppConstants.clientId,
    };

    try {
      ApiResult<BannerResponse> bannerResponse =
          await bankBannerRepository.getBankBanner(queryParams, headers);
      bannerResponse.when(success: (BannerResponse bannerResponse) async {
        AppLog.e("tag", "success: ${jsonEncode(bannerResponse.detail)}");

        emitter(ApiResponseState.completed(bannerResponse.detail));
      }, failure: (AppException ex) async {
        AppLog.e("tag", ex.message);
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      AppLog.e("exception", e.message);
      emitter(ApiResponseState.error(e));
    }
  }
}
