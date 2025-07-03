import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/DefaultResponse/DefaultResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetEvent.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/InternetState.dart';
import 'package:mbank_app_flutter/ui/services/Internet/bloc/repository/InternetRepository.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetPackages/CgInternetPackagesResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/CgInternet/CgInternetResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/DishHomeInternetTv/DishHomeInternetResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGeneralPackages/InternetGeneralPackageResponse.dart';
import 'package:mbank_app_flutter/ui/services/Internet/model/InternetGenericPackages/InternetGenericPackagesResponse.dart';

class InternetBloc extends Bloc<InternetEvent, GlobalApiResponseState> {
  final InternetRepository internetRepository;

  InternetBloc({required this.internetRepository}) : super(const InitialState()) {
    on<FetchInternetPackagesEvent>(fetchInternetGenericPackages);
    on<RequestInternetPaymentEvent>(paymentInternet);
    on<FetchInternetGeneralPackagesEvent>(fetchInternetGeneralPackages);
    on<FetchDishHomeInternetPackagesEvent>(fetchDisHomeInternetPackages);
    on<FetchCgNetDetailsEvent>(fetchCgNetDetails);
    on<FetchCgNetPackagesEvent>(fetchCgNetPackages);
    on<RequestCGInternetPaymentEvent>(paymentCGInternet);
    on<RequestTVPaymentEvent>(paymentTV);
  }

  fetchInternetGenericPackages(InternetEvent event,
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
  fetchInternetGeneralPackages(InternetEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchInternetGeneralPackagesEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'username': event.username,
        'customer_id':event.customerId,
        'service_identifier': event.serviceIdentifier
      };
      try {
        ApiResult<InternetGeneralPackageResponse> apiResult = await internetRepository.fetchInternetGeneralPackages(params);
        apiResult.when(success: (InternetGeneralPackageResponse response) async {
          emitter(InternetGeneralPackagesSuccessState<InternetGeneralPackageResponse>(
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
  fetchDisHomeInternetPackages(InternetEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchDishHomeInternetPackagesEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'username': event.username,
        'customer_id':event.customerId,
        'service_identifier': event.serviceIdentifier
      };
      try {
        ApiResult<DishHomeInternetResponse> apiResult = await internetRepository.fetchDishHomeInternetPackages(params);
        apiResult.when(success: (DishHomeInternetResponse response) async {
          emitter(InternetGeneralPackagesSuccessState<DishHomeInternetResponse>(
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
  fetchCgNetDetails(InternetEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchCgNetDetailsEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'userId': event.userId,
      };
      try {
        ApiResult<CgInternetResponse> apiResult = await internetRepository.fetchCgNetDetails(params);
        apiResult.when(success: (CgInternetResponse response) async {
          emitter(InternetGeneralPackagesSuccessState<CgInternetResponse>(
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
  fetchCgNetPackages(InternetEvent event,
      Emitter<GlobalApiResponseState> emitter,) async {
    if (event is FetchCgNetPackagesEvent) {
      emitter(const ApiLoadingState());
      var params = {
        'userId': event.userId,
      };
      try {
        ApiResult<CgInternetPackagesResponse> apiResult = await internetRepository.fetchCgNetPackages(params);
        apiResult.when(success: (CgInternetPackagesResponse response) async {
          emitter(InternetGeneralPackagesSuccessState<CgInternetPackagesResponse>(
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
  paymentCGInternet(InternetEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is RequestCGInternetPaymentEvent) {
      emitter(const ApiLoadingState());

      var queryParams = {
        'accountNumber': event.accountNumber,
      };

      try {
        ApiResult<DefaultResponse> apiResultResponse = await internetRepository.cgInternetPayment(queryParams, event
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
  //For TV Payment cause used on InternetGeneralDetailsView View so added here
  paymentTV(InternetEvent event, Emitter<GlobalApiResponseState> emitter) async {
    if (event is RequestTVPaymentEvent) {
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
        ApiResult<DefaultResponse> apiResultResponse = await internetRepository.tvPayment(queryParams, event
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