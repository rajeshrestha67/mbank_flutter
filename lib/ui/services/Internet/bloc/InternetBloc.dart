import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetEvent.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetState.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/repository/InternetRepository.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackagesResponse.dart';

class InternetBloc extends Bloc<InternetEvent, GlobalApiResponseState> {
  final InternetRepository internetRepository;

  InternetBloc({required this.internetRepository}) : super(const InitialState()) {
    on<FetchInternetPackagesEvent>(fetchInternetGenricPackages);
    on<RequestInternetPaymentEvent>(paymentInternet);
  }

  fetchInternetGenricPackages(InternetEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchInternetPackagesEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'username': event.username,
        'customer_id':event.customerId,
        'service_identifier': event.serviceIdentifier
      };
      try {
        ApiResult<InternetGenericPackagesResponse> apiResult = await internetRepository.fetchInternetGenericPackages(params);
        apiResult.when(success: (InternetGenericPackagesResponse response) async {
          emitter(InternetGenericPackagesSuccessState<InternetGenericPackagesResponse>(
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
  paymentInternet(InternetEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is RequestInternetPaymentEvent) {
      emitter(const ApiLoadingState());

      var queryParams = {
        'service_identifier': event.serviceIdentifier,
        'account_number': event.accountNumber,
        'username': event.username,
        'customer_id': event.customerId,
        'amount': event.amount,
        'mPin': event.mPin
      };

      try {
        ApiResult<DefaultResponse> apiResultResponse = await internetRepository.internetPayment(queryParams, event
            .internetGenericPojo.hashResponse);
        apiResultResponse.when(success: (DefaultResponse response) async {
          emitter(InternetPaymentSuccessState<DefaultResponse>(data: response));
        }, failure: (AppException ex) {
          emitter(ApiErrorState(exception: ex));
        });
      } on AppException catch (ex) {
        emitter(ApiErrorState(exception: ex));
      }
    }
  }
}