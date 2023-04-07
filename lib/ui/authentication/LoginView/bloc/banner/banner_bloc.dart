import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:equatable/equatable.dart';
import 'package:mbank_app_flutter/network/ApiFactory.dart';
import 'package:mbank_app_flutter/network/ConnectivityService.dart';
import 'package:mbank_app_flutter/network/apiResponse/BannerResponse.dart';

part 'banner_event.dart';

part 'banner_state.dart';

class BannerBloc extends Bloc<BannerEvent, BannerState> {
  final ApiFactory apiFactory;
  final ConnectivityService connectivityService;

  BannerBloc(this.apiFactory, this.connectivityService)
      : super(BannerLoading()) {
    on<BannerEvent>((event, emit) {
      if (event == ConnectivityResult.none) {
        print('No Internet');
        add(NoInternetEvent());
      } else {
        print('Yes Internet');
        add(LoadBannerEvent());
      }
    });

    on<LoadBannerEvent>((event, emit) async {
      emit(BannerLoading());
      final response = await apiFactory.getBanner();
      print("banner data loaded : "+ response.toString());
      emit(BannerLoaded(response.detail));
    });

    on<NoInternetEvent>((event, emit) {
      emit(BannerNoInternetState());
    });
  }
}
