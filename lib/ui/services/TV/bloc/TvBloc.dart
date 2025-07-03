import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralPackageResponse.dart';
import 'package:mbank_app_flutter/ui/services/TV/bloc/TvEvent.dart';
import 'package:mbank_app_flutter/ui/services/TV/bloc/TvState.dart';
import 'package:mbank_app_flutter/ui/services/TV/bloc/respository/TvRespository.dart';

class TvBloc extends Bloc<TvEvent, GlobalApiResponseState> {
  final TvRepository tvRepository;

  TvBloc({required this.tvRepository}) : super(const InitialState()) {
    on<FetchTvDetailsEvent>(fetchTvDetailBills);
  }
  fetchTvDetailBills(TvEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchTvDetailsEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'username': event.username,
        'customer_id':event.customerId,
        'service_identifier': event.serviceIdentifier
      };
      try {
        ApiResult<InternetGeneralPackageResponse> apiResult = await tvRepository.fetchInternetGenericPackages(params);
        apiResult.when(success: (InternetGeneralPackageResponse response) async {
          emitter(TvDetailsSuccessState<InternetGeneralPackageResponse>(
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
