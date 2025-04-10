import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/ApiConstants.dart';
import 'package:mbank_app_flutter/network/apiResponse/OfferAndServicesResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/LoanAppResponse/LoanAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/productAppResponse/ProductAppResponse.dart';
import 'package:mbank_app_flutter/network/apiResponse/productResponse/serviceAppResponse/ServiceAppResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/network/repository/OfferAndServicesRepository.dart';
import 'package:mbank_app_flutter/network/repository/ProductAndServiceRepository.dart';
import 'package:mbank_app_flutter/support/ConfigConstants/AppConstants.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/support/utils/extensions/AppLog.dart';

part 'productAndServiceEvent.dart';

String tag = "ProductAndServicesBloc";

class ProductAndServicesBloc
    extends Bloc<ProductAndServicesEvent, ApiResponseState> {
  final ProductAndServicesRepository productAndServicesRepository;

  ProductAndServicesBloc({required this.productAndServicesRepository})
      : super(ApiResponseState.loading("")) {
    on<FetchProductDetails>(fetchProductDetails);
    on<FetchServiceDetails>(fetchServiceDetails);
    on<FetchLoanDetails>(fetchLoanDetails);
  }
  var headersArgs = {
    'client': AppConstants.clientId,
  };

  void fetchProductDetails(FetchProductDetails event,
      Emitter<ApiResponseState> emitter) async {
    AppLog.i(tag, "Loading Product Details");
    emitter(ApiResponseState.loading("Loading Product details"));

    AppLog.i(tag, "client id = $headersArgs");
    try {
      ApiResult<ProductAppResponse> apiResult =
          await productAndServicesRepository.fetchProduct(
              headersArgs);
      apiResult.when(
          success: (ProductAppResponse productAppResponse) async {
        AppLog.i(tag, "$productAppResponse");
        emitter(ApiResponseState.completed(productAppResponse));
      }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Product Details");
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      AppLog.i(tag, "Error Fetching Product details");
      emitter(ApiResponseState.error(e));
    }
  }

  void fetchServiceDetails(FetchServiceDetails event,
      Emitter<ApiResponseState> emitter) async {
    AppLog.i(tag, "Loading Services Details");
    emitter(ApiResponseState.loading("Loading Offer and Services details"));


    AppLog.i(tag, "client id = $headersArgs");
    try {
      ApiResult<ServiceAppResponse> apiResult =
      await productAndServicesRepository.fetchService(
          headersArgs);
      apiResult.when(
          success: (ServiceAppResponse serviceAppResponse) async {
            AppLog.i(tag, "$serviceAppResponse");
            emitter(ApiResponseState.completed(serviceAppResponse));
          }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Service Details");
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      AppLog.i(tag, "Error Fetching Service details");
      emitter(ApiResponseState.error(e));
    }
  }

  void fetchLoanDetails(FetchLoanDetails event,
      Emitter<ApiResponseState> emitter) async {
    AppLog.i(tag, "Loading Loan Details");
    emitter(ApiResponseState.loading("Loading Loan details"));

    AppLog.i(tag, "client id = $headersArgs");
    try {
      ApiResult<LoanAppResponse> apiResult =
      await productAndServicesRepository.fetchLoan(
          headersArgs);
      apiResult.when(
          success: (LoanAppResponse loanAppResponse) async {
            AppLog.i(tag, "$loanAppResponse");
            emitter(ApiResponseState.completed(loanAppResponse));
          }, failure: (AppException ex) async {
        AppLog.i(tag, "Error Fetching Loan Details");
        emitter(ApiResponseState.error(ex));
      });
    } on AppException catch (e) {
      AppLog.i(tag, "Error Fetching Loan details");
      emitter(ApiResponseState.error(e));
    }
  }
}
