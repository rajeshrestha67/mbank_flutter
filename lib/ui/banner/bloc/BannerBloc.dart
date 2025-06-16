import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/banner/bloc/BannerState.dart';

import '../../../network/apiResponse/FooterBannerResponse.dart';
import '../../../network/base/ApiResult.dart';
import '../../../network/repository/BankBannerRepository.dart';
import '../../../support/ConfigConstants/AppConstants.dart';
import '../../../support/utils/extensions/AppLog.dart';
import 'BannerEvent.dart';

class BannerBloc extends Bloc<BannerEvent, GlobalApiResponseState> {
  final BankBannerRepository bankBannerRepository;

  String tag = "BannerBloc";

  BannerBloc({required this.bankBannerRepository}) : super(const InitialState()) {
    on<BannerFetchEvent>(fetchBankBanner);
    on<FooterBannerFetchEvent>(fetchFooterBanner);
  }

  void fetchBankBanner(BannerFetchEvent bankBannerFetchEvent, Emitter<GlobalApiResponseState> emitter) async {
    emitter(const ApiLoadingState());
    var queryParams = <String, String>{};

    if (bankBannerFetchEvent.bannerPojo.type != null && bankBannerFetchEvent.bannerPojo.type == BannerType.WithType && bankBannerFetchEvent.bannerPojo.bannerService != null) {
      var args = <String, String>{"type": bankBannerFetchEvent.bannerPojo.bannerService!};
      queryParams.addAll(args);
    }

    final headers = <String, String>{
      "client": AppConstants.clientId,
    };

    try {
      ApiResult<BannerResponse> bannerResponse = await bankBannerRepository.getBankBanner(queryParams, headers);
      bannerResponse.when(success: (BannerResponse bannerResponse) async {
        emitter(FetchBankBannerSuccessState(data: bannerResponse.detail));
      }, failure: (AppException ex) async {
        AppLog.e(tag, ex.message);
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      AppLog.e("exception", ex.message);
      emitter(ApiErrorState(exception: ex));
    }
  }

  void fetchFooterBanner(
    FooterBannerFetchEvent footerBannerEvent,
    Emitter<GlobalApiResponseState> emitter,
  ) async {
    emitter(const ApiLoadingState());

    try {
      ApiResult<FooterBannerResponse> bannerResponse = await bankBannerRepository.getFooterBanner(null, null);
      bannerResponse.when(success: (FooterBannerResponse bannerResponse) async {
        emitter(FetchFooterBannerSuccessState(data: bannerResponse.detail));
      }, failure: (AppException ex) async {
        AppLog.e(tag, ex.message);
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      AppLog.e("$tag exception", ex.message);
      emitter(ApiErrorState(exception: ex));
    }
  }
}
