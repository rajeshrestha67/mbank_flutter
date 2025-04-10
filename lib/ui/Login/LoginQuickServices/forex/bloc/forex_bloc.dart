import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/ForexResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/ForexRepository.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'forex_event.dart';
part 'forex_state.dart';

class ForexBloc extends Bloc<ForexEvent, ApiResponseState> {
  final ForexRepository forexRepository;

  ForexBloc({required this.forexRepository})
      : super(ApiResponseState.loading('')) {
    on<ForexDetailFetchEvent>(forexDetailFetchEvent);
  }

  void forexDetailFetchEvent(
      ForexDetailFetchEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading("Loading Forex Details"));
    AppLog.e('forexBloc', 'Loading State forex');
    try {
      ApiResult<ForexResponse> apiResult =
          await forexRepository.fetchForexDetails();
      apiResult.when(success: (ForexResponse forexResponse) async {
        AppLog.e('forexBloc', 'Complete State forex');
        emitter(ApiResponseState.completed(forexResponse));
      }, failure: (AppException ex) async {
        emitter(ApiResponseState.error(ex));
        AppLog.e('forexBloc', 'Error State forex $ex');
      });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
      AppLog.e('forexBloc', 'Error State forex $e');
    }
  }
}
