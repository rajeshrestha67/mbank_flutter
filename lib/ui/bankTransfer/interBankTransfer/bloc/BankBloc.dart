import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mbank_app_flutter/network/apiResponse/bankTransferResponse/AccountValidationApiResponse.dart';
import 'package:mbank_app_flutter/network/base/ApiResponseState.dart';
import 'package:mbank_app_flutter/network/base/ApiResult.dart';
import 'package:mbank_app_flutter/support/exceptions/AppException.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/bloc/BankEvent.dart';
import 'package:mbank_app_flutter/ui/bankTransfer/interBankTransfer/repository/BankRepository.dart';

class BankBloc extends Bloc<BankEvent, ApiResponseState> {
  final BankRepository repository;

  BankBloc({required this.repository}) : super(ApiResponseState.loading('')) {

  }

  validateAccount(
      AccountValidationEvent event, Emitter<ApiResponseState> emitter) async {
    emitter(ApiResponseState.loading(""));

    var params = {
      "destinationAccountNumber": event.accountValidationPojo.accountNumber,
      "destinationAccountName": event.accountValidationPojo.accountHolder,
      "destinationBankId": event.accountValidationPojo.bankId,
      "coop": event.accountValidationPojo.isCoop
    };

    try {
      ApiResult<AccountValidationApiResponse> accountValidationApiResponse =
          await repository.validateAccount(params);
      accountValidationApiResponse.when(
          success: (AccountValidationApiResponse response) async {
            emitter(ApiResponseState.completed(response));
          },
          failure: (AppException exception) {
            emitter(ApiResponseState.error(exception));
          });
    } on AppException catch (e) {
      emitter(ApiResponseState.error(e));
    }
  }
}
