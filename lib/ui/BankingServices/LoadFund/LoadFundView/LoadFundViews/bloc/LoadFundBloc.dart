import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundViews/Model/LoadFundDetailsResponse.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundViews/bloc/LoadFundEvent.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundViews/bloc/LoadFundState.dart';
import 'package:mbank_app_flutter/ui/BankingServices/LoadFund/LoadFundView/LoadFundViews/bloc/Repository/LoadFundViewRepository'
    '.dart';


class LoadFundViewBloc extends Bloc<LoadFundViewEvent,
    GlobalApiResponseState> {
  final LoadFundViewRepository loadFundViewRepository;

  LoadFundViewBloc({required this.loadFundViewRepository})
      : super(const InitialState()) {
    on<LoadFundViewEventDetailsFetch>(loadFundDetails);
  }

  loadFundDetails(LoadFundViewEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is LoadFundViewEventDetailsFetch) {
      emitter(const ApiLoadingState());

      try {
        ApiResult<LoadFundDetailsResponse> apiResult = await loadFundViewRepository.loadFundDetails(null, null);
        apiResult.when(success: (LoadFundDetailsResponse response) async {
          emitter(LoadFundDetailsApiSuccessState<LoadFundDetailsResponse>(
            data: response, message: '',));
        },
          failure: (AppException ex) async {
            emitter(ApiErrorState(exception: ex));
          },
        );
      } on AppException catch (e) {
        emitter(ApiErrorState(exception: e));
      }
    }
  }
}