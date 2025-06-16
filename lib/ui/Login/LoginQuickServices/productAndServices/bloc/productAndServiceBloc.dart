import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OfferAndServicesResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/LoanAppResponse/LoanAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/productAppResponse/ProductAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/serviceAppResponse/ServiceAppResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/base/GlobalApiResponseState.dart';
import 'package:mbank_app_flutter/network/repository/OfferAndServicesRepository.dart';
import 'package:mbank_app_flutter/network/repository/ProductAndServiceRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';
import 'package:mbank_app_flutter/ui/Login/LoginQuickServices/productAndServices/bloc/ProductAndServiceApiState.dart';

part 'productAndServiceEvent.dart';

String tag = "ProductAndServicesBloc";

class ProductAndServicesBloc extends Bloc<ProductAndServicesEvent, GlobalApiResponseState> {
  final ProductAndServicesRepository productAndServicesRepository;

  ProductAndServicesBloc({required this.productAndServicesRepository}) : super(const InitialState()) {
    on<FetchProductDetails>(fetchProductDetails);
    on<FetchServiceDetails>(fetchServiceDetails);
    on<FetchLoanDetails>(fetchLoanDetails);
  }

  var headersArgs = {
    'client': AppConstants.clientId,
  };

  void fetchProductDetails(FetchProductDetails event, Emitter<GlobalApiResponseState> emitter) async {
    AppLog.i(tag, "Loading Product Details");
    emitter(const ApiLoadingState());

    AppLog.i(tag, "client id = $headersArgs");
    try {
      ApiResult<ProductAppResponse> apiResult = await productAndServicesRepository.fetchProduct(headersArgs);
      apiResult.when(success: (ProductAppResponse productAppResponse) async {
        AppLog.i(tag, "$productAppResponse");
        emitter(ProductApiSuccessState(data: productAppResponse));
      }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Product Details");
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      AppLog.i(tag, "Error Fetching Product details");
      emitter(ApiErrorState(exception: ex));
    }
  }

  void fetchServiceDetails(FetchServiceDetails event, Emitter<GlobalApiResponseState> emitter) async {
    AppLog.i(tag, "Loading Services Details");
    emitter(const ApiLoadingState());

    AppLog.i(tag, "client id = $headersArgs");
    try {
      ApiResult<ServiceAppResponse> apiResult = await productAndServicesRepository.fetchService(headersArgs);
      apiResult.when(success: (ServiceAppResponse serviceAppResponse) async {
        AppLog.i(tag, "$serviceAppResponse");
        emitter(ServiceDetailApiSuccessState(data: serviceAppResponse));
      }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Service Details");
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      AppLog.i(tag, "Error Fetching Service details");
      emitter(ApiErrorState(exception: ex));
    }
  }

  void fetchLoanDetails(FetchLoanDetails event, Emitter<GlobalApiResponseState> emitter) async {
    AppLog.i(tag, "Loading Loan Details");
    emitter(const ApiLoadingState());

    AppLog.i(tag, "client id = $headersArgs");
    try {
      ApiResult<LoanAppResponse> apiResult = await productAndServicesRepository.fetchLoan(headersArgs);
      apiResult.when(success: (LoanAppResponse loanAppResponse) async {
        AppLog.i(tag, "$loanAppResponse");
        emitter(LoanProductApiSuccessState(data:loanAppResponse));
      }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Loan Details");
        emitter(ApiErrorState(exception: ex));
      });
    } on AppException catch (ex) {
      AppLog.i(tag, "Error Fetching Loan details");
      emitter(ApiErrorState(exception: ex));
    }
  }
}
