import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResponse.dart';

import '../../../../configs/Strings.dart';
import '../../../../network/repository/HomeRepository.dart';
import 'HomeEvent.dart';

class HomeBloc extends Bloc<HomeEvent, ApiResponse> {
  final HomeRepository homeRepository;

  HomeBloc({required this.homeRepository}) : super(ApiResponse.loading('')) {
    on<FetchUserDetail>(fetchUserDetail);
  }

  fetchUserDetail(FetchUserDetail event, Emitter<ApiResponse> emitter) async {
    emitter(ApiResponse.loading("Loading"));
    try {
      final response = await homeRepository.getUserDetail();
      if (response != null) {
        emitter(ApiResponse.completed(response.details));
      } else {
        emitter(ApiResponse.error(Strings.pleaseTryAgain));
      }
    } catch (e) {

    }
  }
}
